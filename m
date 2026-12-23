Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993835;
	b=DTEJeY9kcAiS/UpDIWItp8wiTDuLXfjbVCmuERx0Iy8BfevkHb3GK1mtECz1e9z6qDXn
	 9DRf7HLTvs6RemdizfZ2O9sN0vu+qcdPIhh93Y7gvNBxSBTXDLYBWqJnBWVaoAzLlb36k
	 ycGkGtNHJUNSWJALSXtTmr6xTlLG9xnMUGw95xGduHTa+7iCX+b9qxRsxnpPUd1geFY/k
	 u/LxX00UPkBRQCay5B7yqaEdLLZiYXz492t8zdGLTXLXkfipXkESt2TTpHPQ0GxNDZFwH
	 UuH9OOqGbRVMXLEtiHYYxObE2k7/3w8OtasJS6AaH+SvpFQUouTBD+s9iqdFNTaC30w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mspj+lw6W81ACWl5Kxll42v2+Td0GMfXgPbmJfMTGBc=;
	b=Ma72r31bJO+f6NuDI+ozWccP3xZwvrTo/8PYcDPxs3TIAMgndnqIq1CW3DLFBMl+j0It
	 G/qrrF3NPLeC9fSk7NhvMsMfGp6qTI0bbf40WsUNCaRFnDHirwptwX1TfgFYGe0YScs9C
	 nghQLNqImdqQ4C3OEL6Qa2VZXSyUf3F9XGUpAqSjn3A3itng34IV5ftdaeevbnyy9TBgf
	 S/k6AY0ZRvNtlaOUfy5vrL1NxrF3NRklAsRIKmN8l43DRQ5zhKwYt83NaJ/YlYbZPJ2Hy
	 WcmRQ1Kilr1os8XhJDv8ZkgAB70kyZX+Me4iDIrelqeZ363VF2MgZEZVvVCcAukrIeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbWQoSQl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B07606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 02:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbWQoSQl
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-58041c193fcso558854b6e.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 18:43:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797993834; cv=none;
        d=google.com; s=arc-20260327;
        b=mdIZOm5JZW+N2/+Ltz+apDZkncjp/mii7ZXuN8fqNlJEk4kNIMaugKCjxpQF63388E
         r+RnttnBdR3VIGkjhCi0MdqkrWLddCbyWcUo+TZ9HAAOfr0YU8Wux9sh+eyMYx/8cng8
         DroUCVNdWK926JqJ/ZQh3QQNthUWuOluXx3x4hygsmjtPAyNkJ359W5/xKORGWBe0EON
         yZOAHxuoGQ9+Ki+x70hwYlo/4WhzsUlS0LtEjcA4CEIXIsYkVJcw4Mqea2V902N4D9LA
         XXiGj0f7CMXiV4Y6Qt2U44NcTb/41/wW6hs0bqtYVX7Dw2JEiY5JpXiGZb3+TWj0eSAi
         B6HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mspj+lw6W81ACWl5Kxll42v2+Td0GMfXgPbmJfMTGBc=;
        fh=w//igUKMQl40k8jSkYI6xkmiWQ9jRhy+iKWkt1zcjQM=;
        b=IooOLTJjzcJ/MbWaXuQ/0WbL/WH+n/9M6mc2cLgGcQKx4Jy2CodThorvtVnJIOof3N
         1q0/lvKH+xOXqxvsNhQID6N19XNFf/w4NS7D5O2oe9OAR7xW/gF7x+yHqErtrm7Ysks2
         vtoHWdtnb4SjB4a10bedQf5VYfQwTX3bXko2HLpc97OAd5WTnbLrTAdY3UAL/2QvUNu3
         YM8KMxyqInAF0SxykOjGM0j0g1iT11CIhZoNlSVsU/mSfzqQpC3+iBZMaBitTgwGZEK1
         sZuTl905iaoWgiUsjuUfenCOYPGtKqOAhKB6lqL6BwLHZqFvXPN740LIUXaHXYnmtynL
         xvRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993834; x=1798598634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mspj+lw6W81ACWl5Kxll42v2+Td0GMfXgPbmJfMTGBc=;
        b=XbWQoSQlwejcehERCYUrk+hhm7M9CWEFbxh0d/SDCaB4r37ghVRwTkteftBfqZPVsM
         eC8d0gdS5IWE2SoDMA+nMLkuociowrWebUDK+kAIjAUYhu7XoW8DxewQsc45O0tmqGia
         GXYJg+zEHHFW99gRMkBVXdeWLn3ESix2mq1JI8JBX5OqtQy+zMmsn0Cb0YP+ry+/7ort
         xMQwSEHJvjYzQ/XgymeJb1RmiSG+/q6uAyL4Ns8+etFIuMB8F1aDaql/jGB6BiU6K3s+
         H3dGsS4czZUFwfddUCViClOENdC9ty2lmpUr4hTyGlyw4Dzs9F/AFQPEtQf9+e4NXC3y
         f5aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993834; x=1798598634;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mspj+lw6W81ACWl5Kxll42v2+Td0GMfXgPbmJfMTGBc=;
        b=Kd1k41h8ZqTxq4rMp8Dd/Tort8WOY5cKBtgu+zfVaqHoF6h4YMmAGPx5b0XJB/TxI3
         BZlqvqAM56WVgY0KsU0Hj8Rdnowjhr2zS6H65/XXssJQ/EfLk/H3xS1GO44MAK8MxRN/
         WNV+NqJLYf04D1CwCvlHSMe2z0JAqGo2+5jm8zVht8mLnDdBUjZ1Xyy/7tKiUrP6rQBs
         L5AyzlF8Jn0CKFAB8KH52PFUsZIiYwBVPYaJfPhHc7WmdFlGehkpGqGTanONgKNYIT2G
         /k8TnrWOL2IPNLsYH9kQ92QlM0PoC1I08RwK2ZTfwcBEBxWhkn/MNw+Fk45ZRECflKja
         8uCA==
X-Gm-Message-State: AB4q+uFw3O/3HprUd3akyL4VDLlcxvSXlXjoADk6JxSDLYtJceG3FIrP
	8I44pzmSHmJw2wmDe0+WEW1qw2m9aSkLp944XDvJqqByRhD1skFshTI55m9mnYfW4ZdDQW0mZST
	kxQe390cuqUn3NXIoniKHslT1rkBwPYpX9wubYN8duo48
X-Gm-Gg: AZFdTZdHpQiaG0u38V4icN08RUUtJALFRUddQNZ0tdDoBgVKK2O5Zs0qBuZCjDINOGx
	YgH+6fWwBaYNj/DW3/q6N4hUKPwNkYGL7rSgx9b3arXWt10hJWYbwk4DB6G/Oz4L7r1R9CdTwVQ
	y7EgWI1p2srFUBzDwjxkB05I2/Y3c24um+z+vPW9eQmVfkq0q/CGStyMg5+hdYtBxlfDR30d5YL
	Jf1ime8gunnq0o4OzLVnMG9KMZ97Da3Lza0s4jQE7/hEJYvXtCJzrAwTSrY6r/+QvD3Ir8Vd+vu
	KAWsX4utXbqmPJoRHNGmTB1tpg6afYjY21aVGrgpf4+xbaRLeFtacwrsOgMN+AOeDPhKEcEoQLo
	FWYk3stL4iTm5hQMFS76hDOCa36xp4jtDoVQdkDvv9RT3XnclcQudGj4yfkxa/v48m7pgPTTB
X-Received: by 2002:a05:6808:c1fb:b0:57e:6453:87cc with SMTP id
 5614622812f47-5899edd6184mr3591177b6e.66.1797993834122; Tue, 22 Dec 2026
 18:43:54 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Date: Wed, 23 Dec 2026 06:13:18 +0330
X-Gm-Features: Aa3M54ppxNzrgE2PLBYYDsyuNd9igPEngph-RN1XPF-WG2kp875clJLbxC2s1YA
Message-ID: <CAMuMMbpaW4fW8of9du4qtiCQ5AumNcXZ0ijKZf6kCBhEN67Tqg@mail.gmail.com>
Subject: [RFC BlueZ] PAwR support in BlueZ: D-Bus API or PA sockets?
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Roland Schober <rolandschober1968@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Luiz and Roland,

I built on Roland's PA socket RFC [1], added kernel support for the
responder role and PAST, and wired up bluetoothctl through a small
D-Bus API in bluetoothd.

I tested both roles with an nRF54L15 DK passed through to QEMU/KVM.
From bluetoothctl I started a PAwR train and got replies from a badge.
Then I switched roles. The badge received the DK's replies with both
direct sync and PAST. For PAST I had to wait for a connection parameter
update to finish.

Before I go further, would you prefer a D-Bus API for PAwR, or should
bluetoothctl and other applications use BTPROTO_PA directly?

If D-Bus makes sense, would you extend LEAdvertisingManager1 and
LEAdvertisement1 or keep periodic advertising separate?

Is anyone already working on this in BlueZ? I'd be happy to share my
prototype and coordinate the work.

Thanks,
Kazem Firouzmandi

[1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1-rolandschober1968@gmail.com/
