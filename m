Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065815;
	b=pXgykQ9xEz+yiJk3RcsUcvqEb4rCo7S/SEzBEOCMGiewROCs2EX9wCpXL8Tg8DGp8dUv
	 CySWV7gwECimmnR5Yhotr1EvozvW1hPRlnQup+eyjk3y/DU+vOxkf+Xw8pXhElDkuSDID
	 nLXEPOhpBPt+Yb4RxjAfyAVo9t1MPFdZ4CyVJugwI9MQQjckrHFjyWo1SKKNuIzg/PNpP
	 wjDoi9kkhxfEEn++iRWAiyrkTa7fuvrCQ+n93CySxUTzVBvW1RqiyDPfLHiqArDv3vrlJ
	 v+aIKJuCc7X/LEVqe/8jDPd985m6zvAL4Ror7GqdC1Ae4/FQVLTbUGitLz8ErqesnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KHyO4asJxqQhvtyBihPAadyIfgx5BglSXat0HKyuGoM=;
	b=Q6J+HNCIr2tfd6yXofiAwwqg+DpGy35gcNsuMmyDnoonfn3NMPRvBipWTe6y8QIXtgsI
	 HkxMUzLXGj244gBqXbYHhLd5/hbOphZ4ls1LslQOgfwmI49rm4MWQfR4Ul5axm+Qw9e1Q
	 bJa35+mJwaJMuXaexAbhfN1zSAtS9zFXB3EDeTqxa8PGZBwGKGbOpG2ixZUoB4pz8qLtF
	 500M0wmdhc3Sz6AoPTel1TdW3leLaPZI9o6hpoNC8wD3ZyqBvk/BpLDdI/zGoy+10Lp7C
	 byLQ14Ts/bWex8xix2gc2GgYXW/N6RmVkoZCwLkoComWvbu66HDPOWieY1yYsAhchJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9VgWTwQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7E9606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 22:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9VgWTwQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1319098f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 14:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798065813; x=1798670613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHyO4asJxqQhvtyBihPAadyIfgx5BglSXat0HKyuGoM=;
        b=y9VgWTwQBUmFh9VunFK2S+9H5OE71LJenAJzyfr5guG1K9mRowInLcqvo/MD+jL2xo
         ziwqP0wdwryexOKyMO2Qa9B6qXZ7SbOitVVdwoWM+uWEYlrKcV3fZKnj9EHYj8daXy2N
         3ikoXbS9uRCuwkyxkVGPyQceKi0ZOK+qELGLuGZjSC4c3tq0X3NLG1HYfgjW2TVOa3JY
         1Fbv8WaC086UUVArIKxIdmtoOoUjOO25dzPp3edQmB1P967zWI9C3Sgx7LYlzTsgUbLL
         f1QEpJF16YwLYJoAp35eBNSLlpEgqjkVv43tBxOn9G07/3pNesnuguR8z9g1oqzjpaul
         XAdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798065813; x=1798670613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHyO4asJxqQhvtyBihPAadyIfgx5BglSXat0HKyuGoM=;
        b=wdFG2JwZqAsIZFueajvY+TlJVsFCcfY7U9ILTtOlCqhwFiICPNnAXD4r8DHcXc+zhP
         ENqvORgEMPpoeJXfQ8igkQjv/41Hvyyf6q6wXVsHmgUCaZxhCuPaJ+Iba7XF6byYyF9L
         YyHuEU/ef0XIcQQxc01xbCl7f3E1c1VD83z632j1aLijzibPjl2mFZGNdJ5rrwz5GQDj
         9q8jcqPFH7/qAoHvJUJuqx9uqEIjZQ+EHWQ4eqSDUK1AjOrU95KPyaOutLJhhSIrB3L0
         lPFGJ8aO54GmQuQwZa5yQfFtXu2PkAH/SoEyfUDs73bYQfa+ej6bKiKLd8aYjQ8++XhB
         nD9Q==
X-Gm-Message-State: AB4q+uEhbPP49FKipZkNe3Caf8o4rKIPLb3YYJh4jI5wVhuDYsxZ4G2h
	f+EO8IFdZPUqIXItdyG5Tk8uboS2qFLnWmuFAwjBqlP14BLHtI9/TTxJ9R8N
X-Gm-Gg: AZFdTZcfLUUre1TYne0cRE3P3vA82ce9S79uAVdvYEhAXo6ZgtwO9RGW8UKARsmZXqo
	7TNvG/oj8bQehDlosNOb9crdHlmuaR2ow8A2rGi1GUa5bznge0ZyhnADcJRQtUiESgUucmIo8eH
	BYBakqthbsFBFZ6XS00Jyl8hDjwvJ5/6biYZDrXFFeWxGwHTj7uyLRJdUp+svxLUaBTzW/xw9ZM
	5QZ1nhu5QOMFr6uj3XC4VnbKBpWPEgG4FOiVECeLkAYbuwqIEkQv2jn80irlMXbNJofdsCKlE4+
	kozzv3CZ9Rjz5RZ2r9lY/bsHY7WNVJFLuLhj8+15H3VkVATQB7ELPCL+ynMCLDPjJCS5WYweTpD
	KRxXXEck/QUUr6C/+f3Pe0L/nKxVYnG7pjsvUScz+EJoZ9XhKCjS9VOXHFt+kP0X/HWTAZmGPmY
	dbC6a9bQ7cakPLMOtyMIfMZbKNGn1rioJuq8PXwhly8qXo1dmge0YIpzGLnQgQjV8Vjy439WTGy
	hKALui5HyU5HfA+8PIwqkp7Re0bf9kglAvfKvPUmhJkRxI506iiH+YxKTBEA4vXIwSUstLdUArt
	h0cvU/Xfwz/e52i4NK78/iUsMCa8xt4WQhKKVrMuLVYqsQu1wB8+yLXkvA1qJHuiMhqyJHg=
X-Received: by 2002:a5d:6f0d:0:b0:4ef:f799:ceb8 with SMTP id ffacd0b85a97d-4effb7b54b4mr11029388f8f.2.1798065812830;
        Wed, 23 Dec 2026 14:43:32 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm17098292f8f.54.2026.12.23.14.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:43:32 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: linux-bluetooth@vger.kernel.org
Cc: Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] device: Fix auth_retry timeout not being removed on device removal
Date: Wed, 23 Dec 2026 22:43:23 +0000
Message-ID: <20261223224323.974346-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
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

In device_remove(), auth_retry_id is zeroed before being passed to
timeout_remove(), so timeout_remove() always receives 0 and the
pending timer is never cancelled. If the timer fires after the device
has been freed, the callback accesses stale memory.

Commit 7ca747652dc4 ("device: Fix auth_retry timeout not being removed
on reconnect") fixed the same misordering in device_add_connection()
but missed the identical pattern in device_remove().

Swap the two statements so timeout_remove() receives the real timer ID
before it is cleared, matching the corrected order in
device_add_connection().

Fixes: 17a227b77b4e ("device: Limit the number of retries on auth failures")
---
 src/device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/device.c b/src/device.c
index 062c990..b4b81a0 100644
--- a/src/device.c
+++ b/src/device.c
@@ -5689,8 +5689,8 @@ void device_remove(struct btd_device *device, gboolean remove_stored)
 	DBG("Removing device %s", device->path);
 
 	if (device->auth_retry_id) {
-		device->auth_retry_id = 0;
 		timeout_remove(device->auth_retry_id);
+		device->auth_retry_id = 0;
 	}
 
 	if (device->auto_connect) {
-- 
2.47.3

