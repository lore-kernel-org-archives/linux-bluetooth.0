Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349233;
	b=YOD1e2/+u6mWXbMUCjZ3iDZhJhpYPwlV8MSBPL+FNgRo8B3ChW6WtuOVQBIKQgF9sWeX
	 4PtxfTxTw5ij1O5aB4anL5GQfFXqaNI53sV54m86ddspX2fSmEfcD8yB4mZeXgWxmzF3x
	 jneSQKQ8ytvRC0pTcu1BEPw6mO2+ZdiEGkvECtlu6n7vV+fEV4g0P+Cz5BOv7h5Z5jWHH
	 K6Xl2zkhH3Q5MM9NUxBG8n3+oD82T+K0aN5o6ce2SwJjs6QEDaj0bCeeZWymmU4312dri
	 fP0XdOcUDeEUVfimg1behRuLmyvLjoG3IDMPDaTAjSu7mvCbavGovQAWq4laxnKmIiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ec4fmLWIQWlJqtbmfBOr0oZMUWHQ6JIoVg1UmWk7L6Q=;
	b=Eusrqst8Tb84hZcd/fAYbac3/5r6ncnb4thVeQg/01P1e+mDCVL1hbnC6xC1OUN0iijb
	 wLdIPGilm1Rz1etDRBBxVhTxcV6iswsX4cWKsSy2ax3owrPn9jSVchNOYLKo2fE/UK8cj
	 XANEZtRRiQkZabM+Git/HwmSdhalegThXMToqASkUyPhJyyJZ16cJI1JU+OBAVzBpJQrY
	 Hu3NV+ynrf4IqKIOndZftAbywLd30YkItmoaIftj01NlDpikPkthPwIdQKoZm6+I2RoF2
	 ZatyTzA3+J1URNS1IS+a3udOBd3c2RZa8LJQS8BKnP/kJHe/SvXQLuQGgz77ilfXKPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5KiUuc2;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4285606A326
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 15:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4285606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5KiUuc2
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4af173320f9so516507b6e.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349232; x=1797954032; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ec4fmLWIQWlJqtbmfBOr0oZMUWHQ6JIoVg1UmWk7L6Q=;
        b=H5KiUuc2WnHKqCMjbBfPpWREu7d9RFNYusV78HUTNoBel0zPUrtyIC/XOn+orJQORu
         2JHWcaCnzgTxCuqf2pPLjDTJmwxd2otB884N1JKfnhrQv/z8b0UBG9qkoYZ4CL27Yutv
         JX3SuXpCxDFX4qY73N0YrjT9APr90JIsMdRZL3fupSXOhTV1SKX69ci0JwWbjVl4md+S
         YvTEyU4ihuoK3h4dgMmwCF+PBo++/fkGZB2GW8zG2Aym2ymwGlOYyVOTitCe+VjLxZVL
         wnj03Bl5MCuYr5qUb4/CAfwkg7S92tZCE2vXNLO52sVihqXmAUA53NPvfsx/bSRofAjp
         FXdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349232; x=1797954032;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ec4fmLWIQWlJqtbmfBOr0oZMUWHQ6JIoVg1UmWk7L6Q=;
        b=CyB9hLjRvb9WRHWidcROqz0cdFZJfZn0KKuWOYk0I4a4ZFK1DrXqVoPbZCon5Aqb9f
         9NTeSZqDWbWI3KK8X6zdEko3xvIu6HhVAgjiuvcTywxVszqWryGV73dQXduLiEV4vra9
         8HGLuF9lQRRJoAZkkUiIyH+8OuUqAnVDiS6DB9dD5uMSBO3+F+ivGH9mxkJoT4RdtyKO
         8mmT6ixUTUwbG4qglCBSIvmSuIOwwlCMO7BwAlGGmDPmQNxJ3bj7cqZyo1dC+FzbrErd
         VUpevk92YyKXaXDiFrixixTE3P3sohJyb2Nr+B9WJucHM4qF+Km8n4MzQ/ZACyOq+P1p
         8SeQ==
X-Gm-Message-State: APuU4Z8YDa5uohxct5PyNF4zBjzkNl+iz7zatY4p28Ukk0UTtADNnspO
	NxwOFKtVxmTgKnku7zORaHQN406HyzGf2fc6BzJqcDuJ6wy579HpGjx3RLLJ2g==
X-Gm-Gg: AZFdTZdCiHksQ9ReK5RA1XL0SWczXXRL/c1X1ZBPJBntoGGdReHhZBHketMzQeh7n5o
	7/uSKixNs/Ly8bkA6Ga2WwTNQmLjPGm2UJBlzSFrYY0H6EXCWgB2jwV5812jotlKafu+dXlU4ad
	0pnUeSq0REEH0VfQuh32Ci8fewfum2kb/Lhe8Fp+VcnRBkv4KYBctt5BL8dEnNjTOJG6jUS7yrk
	fqxImHdNbPXaCYn1hqEkPtZ1HSwB3u/YVhv70IunQK9ccbmuAXErQkw3qpYSfUf5Z93FM+Wh6b7
	ASFnnJP84s607CWCG9EpJZ59b8u9lJo23vp92On/2vxzJPzJXeACsjrdhXHalzNpcgK/AgezIeI
	PjiCI646Ed+xXarUFEvlEbS4hJk/Mvoc21b7GPlEs3++AEhYzNNTlF9upWwzo7lt3nb71fuD2FV
	rGzK3ZcmvSzHib5GajPy/HsNVa0v5pWpHXy0r+3Emkp17tj+V5NJR2I5ESHDCCcjq7Hm1gtsy3L
	rdyCHNO37+ByK2veshxhWjiBLwZuD9iiMrD/yAGGP5UG6wDElbvAlLYG59QRnhg
X-Received: by 2002:a05:6808:5398:b0:572:e0b1:18e3 with SMTP id 5614622812f47-57fedc256d5mr11318294b6e.37.1797349231785;
        Tue, 15 Dec 2026 07:40:31 -0800 (PST)
Received: from [172.17.0.2] ([20.125.184.101])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5e5bsm1478281b6e.6.2026.12.15.07.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:40:31 -0800 (PST)
Message-ID: <6b215f6f.a8342903.296035.ebe7@mx.google.com>
Date: Tue, 15 Dec 2026 07:40:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6722581731646982045=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, mjg59@srcf.ucam.org
Subject: RE: shared/gatt-client: Do not assume single descriptor is CCC
In-Reply-To: <20261130073318.152100-1-mjg59@srcf.ucam.org>
References: <20261130073318.152100-1-mjg59@srcf.ucam.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6722581731646982045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       shared/gatt-client: Do not assume single descriptor is CCC
   Pull Request: https://github.com/bluez/bluez/pull/2947
   Created:      2026-11-30 09:42:42+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============6722581731646982045==--
