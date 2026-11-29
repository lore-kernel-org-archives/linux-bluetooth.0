Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934121;
	b=4eS5G6doD+ixyR4nJhwgiWOPY0k5d/MmkVJwKJbqxLMIQStwBXvjrDOe7d620KWhCq5k
	 D1ZlRhWgVqvK27jFj0tvZiwJ3lo1w+bDjV6xqd9t5yTddA4k174WsM3NGNLSGilQJ3I47
	 8FvJbR0CrVC+DysGMFFedB9btJzaKI16mJszGdQhDrxI8A/MSlsCgSHOWBGg28jcGjEcM
	 l5EVuTQz6rsMPYvzcitUU9VZDTGn0B9iClxrk8Ch3OZzBkr5a6jqynTBdi+Je7H8VW988
	 5sOK+Uc8dsuE42IKJKzweAkSA/YH6c8Of4RtopQgv1HJ7O0dKZQrzlzJeW6OGjO9oMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IsmhVZqqIjNPaZANkb5CNeADzKSs9HTM+NtMcj0lN6Q=;
	b=BR7Qzayw7sFQT/8IycWE+Hw598+bCOoJDCuCn+0vdsTfJrspYAZaBymXHg0+3HwHHd8T
	 CpK/iAxsytUiQfXbc01e0CA/ZA/22PSF/9m0ZxaM9yftgDN1LR29VZxP8R3t5s/rXYu0b
	 ilNo5zzGYIEydzxOO8sjcnp4aF/Fz6nQz+hhAaqv6NnkT7fiSvU+7+7psVy1gtm6Laa8/
	 oS9IaIWWlLzk9n4DuALCjPJ92GGF5LAzAy8Yphh6S4A0dDFQHhyTuCSrq2/XTeDQjz8eS
	 KEl2gg13AProAxQ0bLW0ePo/182TrfEvWwad9qPj7SHIiL0WRtU8ThOM10a+CtZcuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO4WkNuX;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F162606A31C
	for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 06:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F162606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO4WkNuX
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3841659a12.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 22:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934119; x=1796538919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IsmhVZqqIjNPaZANkb5CNeADzKSs9HTM+NtMcj0lN6Q=;
        b=CO4WkNuXdhSomNKlFpCPJcqG+emnK7rKVS1R0g77/voK4WYVzgl3bfF+fLMMdfQb6g
         FMHcUctUs/nTVXNkXR/5CqawpK01ZUFYhHwaWwCg5xnLik+dZuIvco/yvyb8MZxJY1Ab
         cok1NONA1MvIv3RSrDe9ZxF7oGNZX5kEZJ9J87y+L6QXphpGZ4KhIqGap1us2Fvg3ZvF
         LiLXOXYLFC9IB+DiNrf1/3B0oZkr0IrygE+Ufc8j71bWpRy99BpDC2R7yP7bYDTSvKff
         bm03vK/Mfgu6KAjxHB7RQWfodbovbD2i5GRvMu57IVAjRER01wJ612mcIMivR+8mu+hp
         O0Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934119; x=1796538919;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsmhVZqqIjNPaZANkb5CNeADzKSs9HTM+NtMcj0lN6Q=;
        b=bzcQy+lGt9JBcjn29kFAdju5POeHarJHIGB6wjO/lLJaWKWggeAigpOe5t+qHfz8hg
         +W5I5IvmQt/T7kZj71YyxrPl+B2vOi0D8xZoXJ7swx72fnrquzEidrUoQ2pWH0zKQcGD
         DqiKbq491gRY5nhyI3yNKmOwZOxbQEz+/mSOBg9ErG+6EGxBY6nMpRgq0bkfXJCAh16I
         0L9msjWY17Fv/pO61wQaFJ2xhsipQL9t2guB9jiAm81it9CAaUcEc6tN9BLizHZQ3eb8
         WVCY0fHAWXVON9Sg9mN/uaBpvs+XiT7OAmxq+SYwuh3L/tlm2oEUrwUsB5+9HSgbdu5M
         uhbw==
X-Gm-Message-State: APuU4Z8oNEjaM4lVXBn/X9Bm+DXjFQJD8SUSSoC/yTvoIBhfNjy8wuDK
	envrxueq46WEKuP5AGx5BG5fh939glJf5ooJ0j9nbyZ2waml+J8eZi3GpuxIcoc=
X-Gm-Gg: AZFdTZdNh1q0tHDwMlFKzm+8dm53AFCucgA1Ld8n7tCr3y+ue0bAbBHoBrfNc8lS4sR
	VWZD/2SMqmynvcXLds5N3b2iVMFDmKbmbUiJFN6sqUeTF/+4+NXf3XGN75bJ0HXGKt7Icxt8pj4
	9RDfbOPJEhurx4Nk49gdYJrsWvn8TBgCjYZ/73say6pw04Sg4KYzLj+hEXABKVL64G079fkWFnb
	Tf+joEIUO3cPnpejdcmfUaiMDMTW+09MbrxoD6Q91iicWyxmncXd1vdmX94GzeFkGx3c+4Tkqcy
	tmNvt0Uxn//e5p768I7jgO7DlyqpLWOjX6mDakTuuUBwIxIHj4SMjT7+rGmQvef63+VO9Ov71rk
	kc0Sa+LAwv50b3odhDwVytL+JWov+V3v6TQg+2BsUDGtUbdR31Hh84tJ+PL66fR9JZq4X4xi5Pe
	mg5SbMIijfyek/Adjf9s0xCVzBnVHj2H94J3nFSwOra6oVVrGZfZUCnJkxutMhVdxm2Sj7Sf6Bi
	aEFsK83UzyCmTk+bPXqWAMLGXN7qCeSlKFFyYIncvqItdsy2aUXD7YmCbvXoubhEAQxoKQDUqkP
	h9rHeo2KPj6ff9X7yciijLfrxCyHydLdikVNoQuJZh3lZq3XXG/b8A==
X-Received: by 2002:aa7:da51:0:b0:6ba:37ab:bbea with SMTP id 4fb4d7f45d1cf-6ba37e6ee4bmr15966759a12.18.1795934118713;
        Sat, 28 Nov 2026 22:35:18 -0800 (PST)
Received: from cachyos-x8664 ([37.31.32.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1d49d992sm6038023a12.26.2026.11.28.22.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:35:18 -0800 (PST)
From: =?UTF-8?q?Pawe=C5=82=20Owoc?= <frut3k7@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: =?UTF-8?q?Pawe=C5=82=20Owoc?= <frut3k7@gmail.com>
Subject: [PATCH v3 0/1] device: Add per-device bearer restrictions
Date: Sun, 29 Nov 2026 07:34:43 +0100
Message-ID: <20261129063444.120414-1-frut3k7@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128144557.191151-1-frut3k7@gmail.com>
References: <20261128144557.191151-1-frut3k7@gmail.com>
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
 doc/functional-bearer.rst      |  49 +++
 doc/org.bluez.Device.rst       |  25 +-
 doc/settings-storage.txt       |   1 +
 src/adapter.c                  |  12 +-
 src/bearer.c                   |   9 +
 src/device.c                   | 535 +++++++++++++++++++++++++++++----
 src/device.h                   |   1 +
 test/functional/test_bearer.py | 331 ++++++++++++++++++++
 10 files changed, 951 insertions(+), 66 deletions(-)

-- 
2.56.1

