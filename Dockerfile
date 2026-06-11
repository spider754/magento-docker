FROM php:8.3-fpm

RUN apt-get update && apt-get install -y \
	git \
  curl \
  unzip \
  zip \
  ftp \
  vim \
  libzip-dev \
  libicu-dev \
  libxml2-dev \
  libxslt1-dev \
  libpng-dev \
  libjpeg62-turbo-dev \
  libfreetype6-dev \
  libonig-dev \
  && rm -rf /var/lib/apt/lists/*
  
RUN docker-php-ext-configure gd \
  --with-freetype \
  --with-jpeg
  
RUN docker-php-ext-install \
  bcmath \
  dom \
  fileinfo \
  gd \
  intl \
  ftp \
  mbstring \
  mysqli \
  opcache \
  pcntl \
  pdo_mysql \
  simplexml \
  soap \
  sockets \
  xsl \
  zip

RUN pecl install redis \
  && docker-php-ext-enable redis

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html
