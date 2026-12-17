Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531643;
	b=WCQpjr/OZMfUMJW5N2ZDGp3RUb6+Hu2K9Q4AF7xQDHFBPscOt9nDKry4hNz9R0bRGPLs
	 dIMkGVUpwl9CAz0+HGTRNyn9YNobZRaIo+EeFfLdS9BLK8o9iPh5hmyGrDcyeLUd1sgwJ
	 /KXJpNe2FVautOSWKeOiLNWacPRmbnDr4DUSCl5LOz9FZwDMxGQKLyg4AQ7jgzS0Yq6qa
	 7dkwYYG1zQOUeRKHXk1HfQC0mt52fbB7VK43p9xIhcArhYRUlRvjyht3CdGEu+s4ZGQyc
	 hkQxrBr1eygtsTvKLzRn/rRQ34uSQ3TOUJPilXEa332lOKtDAobkiTFU/c9SWfllG5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AMghWHpKEj2DP0eVl668ev5SU0tKGPb9FZfrtvEy8eM=;
	b=iXky65t5NfrGM6m7m5zoXPlBKj5laJqOpXQxf6aH8QleEdy9VSqUbfYd5l/H4RylTcN9
	 qid3MylTgrgmlLH7qK9tYYivXzg5vSNiDwSm8ZI+MFAW95zZOJzLMyKQYRhH/JrVhxwjr
	 skyoubicO8tQZic4kQJ2xBHe8gQAupIR0cE8qFiR+Jq0JRWInxLFU6SBHzK7JefTtLY66
	 fRu3U+ukRCiNB1nrH6NpNtIBOM1i9yP2TN2mAwAU+Uu29EZ6XrX+IQG/r2vuRI8UOAYKq
	 4zAY1/cTnoMeviag03onFLTKAvXsD/hX3n2GlZGQ3ewAVRgaJmTS0PSR3swe++8HoHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kl9F6ikc;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E688E606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E688E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kl9F6ikc
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so1217078e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531642; x=1798136442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AMghWHpKEj2DP0eVl668ev5SU0tKGPb9FZfrtvEy8eM=;
        b=kl9F6ikc2HN1WmvizhqKrlhPf/rFm8SGMio0B7ZashkC0Sxkpn3Bbg1zbp4md8D3il
         V7gvsgp94hh7GaDPQB83V8kBZVhVFRIFNm+hs263k1w2MyXvq/GJm5G7FEgMMZQGTjWs
         cSV0JWuwlDYNNE1A5ja2Qp8EkBS5p07/d8BJRM3oFu10R3mGQtNQsj0qzTpNsrQP1YQ1
         uU6OY8i3I2KykCU5zQzoDoaETRosVkr1eJknjFI92pQ3j9pedqWy7QkZCYwv9uUkQR/n
         tLLqXoIOxZbgYwfpYf6yQt4qPo0WGnWkK6zqQOo5a6+wBHttN8WqYZ+NwvqYkmtfq6qt
         0a0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531642; x=1798136442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AMghWHpKEj2DP0eVl668ev5SU0tKGPb9FZfrtvEy8eM=;
        b=yFptCSL+Gw1nobHuDI/6uqbY8+i8WKZhhAPcv3F0IwKqxrjEh4CXiHwtTav21TEhhL
         i56UL4HGk3WcNY4fuFfAFlpKzLGrXnJSG3J6N/iZjWW9Ihs1T0JfOKs0ZyIINpCoOHrw
         2WoB0WxgXI87DruUrFebuP9ba4N1NYw/epuahC/sjMB9GIP9gA5yrUtH9taOkloGi2wu
         8h8GrqMynz2AFBeQSrnpzi7r7nc7PY7UAHyB7hiLuS2doQqKQ/+IsC5dHlPuY3Wipjom
         YA+LeVxPd18tPPkcJwK7nu4nSpqBhPOKl25nRhcziFAtEV/aVUji3o33i5E1i5RljiHP
         eGOw==
X-Gm-Message-State: AB4q+uEb+mhJ+UdU+427XkMi0JwAenQAXqnM9NH6QqlkvTf6uafErJJw
	KLq34MYSUlijKP13IWMCS8BADKIevKfmXD3jtamxcF/r/+S0dJ4g9iIT5142h8I4LCI=
X-Gm-Gg: AZFdTZeeVfgScygHeBIpr6+gi3fV1rZHELJaPkGoUQlynTe0bURuXNG1KYlCc8Ptlra
	5eCIgvcfpTw8QCvOLgweXuEZ8/oPiVWK7xvkCZAL23I4B6EHZzKgr+nvUGOsIi57UhWwuwMuXoL
	KIszGbyFPa/QyT0UqCkDFzSvpjgSOUhYvfrpdV+yg9+LF0HXwj/JUaTMFaaEZVHG5iGHxUV5EBR
	D6nTg9Ze/db+Enh4pAETn5DZT/cM0WRRS4wHTJa9A0besKrW5ltc7QxVVCg+0cXAElQtVTBgigs
	e/Rm8hDa8X391T5KMuJFJHf5FORCZi0wPVyjacYA5eflbiC3hmeyg6W1+Ita+Bio2HCU8JVZbve
	Q+f0yHDpFbmh8qIuEZRDY+K1mSGdQIhAlwZjqoOA/DMcH/p7o8BT7uEkuR0ZQjpBHYPqzkzznkj
	sfHpPtljIGMDBCqlYYIkrMCr3bRkQ+HEmSJObZXFoGVIJhZRApWDhYwEitGcEZg0tU/Qvhojrl2
	ci0T1mRMZJteCUYTsl2B8pVjxgAold9xhfn1n+mBDvSluwWbtYyY3+DP/Y8CBcqYcApm09tGSBg
	i3XH2zoSJhA74FvadTBS+w/zPwzMYYDf4q0KvaHr0ZG63ePP7m1RQNp9ZSI5KpH48tWGeJj9yst
	3THcfejnXgizeiWLovUx0WkBTfKnnWvPu9t1oW1HJUTT++LGUP80zDIaja+SS8QvcU9h9HopYS3
	hl
X-Received: by 2002:ac5:c90c:0:b0:5f1:c719:5fbf with SMTP id 71dfb90a1353d-5f1c71960d9mr471806e0c.9.1797531641575;
        Thu, 17 Dec 2026 10:20:41 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.40
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:41 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 01/10] doc/bluetoothctl-endpoint: Document custom capabilities
Date: Thu, 17 Dec 2026 13:20:24 -0500
Message-ID: <20261217182033.965384-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Show how to supply LC3 capabilities at a prompt when the built-in
endpoint does not advertise the required channel count.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/bluetoothctl-endpoint.rst | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/doc/bluetoothctl-endpoint.rst b/doc/bluetoothctl-endpoint.rst
index ba30ef769ec4..84bc61a9d8f2 100644
--- a/doc/bluetoothctl-endpoint.rst
+++ b/doc/bluetoothctl-endpoint.rst
@@ -62,7 +62,14 @@ Register Endpoint.
 :Uses: **org.bluez.Media(5)** method **RegisterEndpoint**
 :<UUID>: Bluetooth service UUID for the endpoint type (required)
 :<codec[:company]>: Codec ID in hex format, optionally with company ID (required)
-:[capabilities...]: Optional codec-specific capability data in hex format
+:[capabilities...]: Optional codec-specific capability bytes. Use ``custom``
+	to enter the bytes at the next prompt instead of using the built-in
+	capabilities. For example, to advertise two-channel LC3 at 48 kHz
+	with 7.5 ms frames of 90 octets:
+
+	| **>endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 6 custom**
+	| **>Enter capabilities:** 3 1 128 0 2 2 1 2 3 2 5 4 90 0 90 0
+	| **>Enter Metadata (value/no):** n
 :Example LC3 BAP source:
 	| **>endpoint.register 00002bcb-0000-1000-8000-00805f9b34fb 0x06**
 	| **>Auto Accept (yes/no):** y
-- 
2.56.1

