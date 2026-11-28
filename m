Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795877256;
	b=oBzenx2B8leIWf9KNs1X88BibHqt9i9bZ8iJCBTFpvGzwuVMTbvLICYetYEwwQkq0+rh
	 hP7tJvcAwUR8UlT42dag1OOaPHaLtzIQ4GT6yaCaiRuNqke4aILO6mI7Xa2MXPL6V7zx7
	 vxT0YLBzNkgKY9OEDxlmkmuGC9v+roILXrb/QkJva2pR1rbWHSF/UGKkyQjSH0Mxt+/Cq
	 mbbQcHyrHnJ0jDsnPuy6kAN6d/7lV99W3aK+EDrW4XPf3urzSu1W64eO+/64B/w9ZpJar
	 duC51h0LrXG8PIe8z1/tqVjzeQgkdisgKI2POu1iW+zIXWsgVoKFQMyiNgd+6RpdlUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795877256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/CiX3HY4fzoRc0fuwo0EiEGFXTF323oAEOeyiEfk3aQ=;
	b=OAill1XzccmP/INx18927J050Erzirmz4ibd0TQteEnOtThUwBD49JhSwVtSPohP7+yI
	 sG4IB8bSE4md/yK1BePKr+QCXafbCVPcSK5p03lOojRUQpFM3WdIi2Fe3vwfYllw9h9ab
	 B+SpegEZuzncJo25E9gpaL2kFjmT4utMkanf8IpbHqESG9a+/Fu0XfIFAI1qcKKvLjyUy
	 uvtS5qUX/N8QnRo+o87DriuknI0Lvdrp33UAqZVNDuyOtEe8igFmgx7/mgh0CG1GP00mB
	 dRNfLpLN2/VMn2HbcwZrBkTWAILoxQPkrcWJiyxVOXF4BlSD/zeKXzDXd2O41Rs72sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ecdaujp;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE88606A31C
	for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 14:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE88606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ecdaujp
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so11304542a12.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 06:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795877254; x=1796482054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/CiX3HY4fzoRc0fuwo0EiEGFXTF323oAEOeyiEfk3aQ=;
        b=0EcdaujpiWWgGUOI1IEg7NxWXFRQaAQuAMhAaVPGoyIWddMdT9HQKk4zGoP87cOZjN
         joIE0U/F5AX8CB51RIwRyCgbRqYXFHViE8wc1lUlbAr7jT/XP88QV2386h87JEZIrks5
         Kr8D9Sj35U8HHHJSTWsq4u9wUjAZykm2v8vk2BA6MwB1M+qFM3RdFipGgRfHQvgxHBEC
         BvvTFIbeRZqBvuxA5zU6wvkEkOZblt7KQZCRl7XvjUKq80XMrwhX7qPDa4ph1o8iCzJb
         cP8d/bgAaHYjkl6Gosc24/HRqn3xoEKHl3V70wQ/ZgK1e4S4BvfMQ0SZqoYIA7xzDj0H
         WWyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795877254; x=1796482054;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CiX3HY4fzoRc0fuwo0EiEGFXTF323oAEOeyiEfk3aQ=;
        b=ZMuIc6pMZAtSBTluEQ0J4ZQcO9tUbZmPRO05eH8y5ab9ZuY/1DVZ6fVlYIiinwVzvZ
         bDqcpSfpmELcqt+wNLFZH/cpAVo5OzstsqSXAl2poF+1vWrLCUruBHmrKBsVcjgUUfc0
         y43m+33N07LAl3G8eyBC4I2jgseHK3FOrJZD6dXDuzBHU945q7kv8lIhw9Fiv2ZOfMVv
         8to2++YTllWdrU/ZKc4fmI0bT/1kucFksKuG16Of8ht9iB1rVP24aDyAZzXcHs3FUHDP
         NcsY488GcQbiFdzDH0Y/PTfrrKCVMhw52aWVtXSflafP/MWj3hDcAzsXcttL7Lgh1Nxy
         PjVg==
X-Gm-Message-State: APuU4Z+RLTUNLEP+9n7Pd5zFUXlet9t5BskjqIYKfWx8JRNo5oNVMQxd
	8bNAEZsJpIv888ZQUCyIeGaXbPX9hrG77E2HWtZjDrQMoBloKc5x8jPLDs690sE=
X-Gm-Gg: AZFdTZcKk9OCPEn81SPNhusTjcZ71ECZyoFWI9ffRKpgdovrz7G9bzpYVmCiiXMHizY
	OfSW3XfagKjWr7oAxJxNoKcxyXIgZPEyMH89n7OH3cBfcswVvtf8HbFXRZpVe9lIXfF7+zwRyET
	Gw5bglWMm9M7rOIiFxShTt/MgrdrUsC4V1HknIA5IkUOJ03Yxoj7O1b+nAGeC4ko+9bLANB9lHD
	A/wl93lAxHpwHsIItN9VLHq/YP50VEX3lxIVAqKLsarrzOxgFq7fLOse87j48ZXWdFtS+h8fBgq
	Yz5GxI7Hc1h7lf/vn+F1k/UuBvhK8jg3xAhh7wk44VIvamNsag3tnhceUclBJKy91N853uF6FXf
	u6cwlR1FPIE9uHkYvF75z+PY/eelv27Wygi4kM5lIhHw3Ej5LVciBI/wnmnj6SjxfXR85DFqXt/
	gjSqo6q0A+HiuyxUzj05h+yZjpRg6qNi2Y10KORwS3VbaP3EZyL4/ioFNQPqG7Os3iQaowGiPTl
	BUwfnH4U6b7bb3DyZRWqEeEf29P+pFs0eBE16pZ/lFGTKzWuapeHgfu8FFPvNcBy0hgP5pvfm2j
	56R0HcKSlOxXaTv1GtBf1O73a+nR7+Ohz38MVZ9tsz+2biPeh6yYaA==
X-Received: by 2002:a05:6402:2046:b0:6b7:749:4bff with SMTP id 4fb4d7f45d1cf-6ba37e81887mr15741079a12.26.1795877254202;
        Sat, 28 Nov 2026 06:47:34 -0800 (PST)
Received: from cachyos-x8664 ([37.31.32.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e78a7sm11725886a12.16.2026.11.28.06.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 06:47:33 -0800 (PST)
From: =?UTF-8?q?Pawe=C5=82=20Owoc?= <frut3k7@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: =?UTF-8?q?Pawe=C5=82=20Owoc?= <frut3k7@gmail.com>
Subject: [PATCH v2 0/1] device: Add per-device bearer restrictions
Date: Sat, 28 Nov 2026 15:45:56 +0100
Message-ID: <20261128144557.191151-1-frut3k7@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128102019.183334-1-frut3k7@gmail.com>
References: <20261128102019.183334-1-frut3k7@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The report in https://github.com/bluez/bluez/issues/2782 describes a
dual-mode headset that connects inconsistently over LE and BR/EDR. In
the reported setup, forcing the controller into LE-only mode avoids
the issue, but also changes behavior for every device.

Add an experimental per-device AllowedBearers property so a device can
be restricted to LE, BR/EDR, or both while the adapter remains in dual
mode. Persist the setting, enforce it alongside device capabilities and
the controller mode, and expose it through bluetoothctl.

The change includes functional tests and documentation.

Address build, documentation, and style-check feedback.

Paweł Owoc (1):
  device: Add per-device bearer restrictions

 client/main.c                  |  33 ++
 doc/bluetoothctl.rst           |  21 ++
 doc/functional-bearer.rst      |  48 +++
 doc/org.bluez.Device.rst       |  25 +-
 doc/settings-storage.txt       |   1 +
 src/adapter.c                  |  12 +-
 src/bearer.c                   |   9 +
 src/device.c                   | 531 +++++++++++++++++++++++++++++----
 src/device.h                   |   1 +
 test/functional/test_bearer.py | 336 +++++++++++++++++++++
 10 files changed, 951 insertions(+), 66 deletions(-)

-- 
2.56.1

