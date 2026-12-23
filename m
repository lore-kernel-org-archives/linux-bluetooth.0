Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061804;
	b=zIfr0dQu03g1gTt7DM1duHMxxkE1wjhmi3N0dI+12HlwJpR5T/AlXLyjTkN1KvDGJVJA
	 +P+WbJzrUM5hNGey9Ku/U24yznfsTG6g5cMUBJ6cqQ5aJ+BjT8eZwenxohMd3ECHJ0Z19
	 Wq6tFWeFCUs3V8SQq0u0OKuGjNnZovmKreR14WL+Bsfmo50km+Tp0X6s3E+1VqThzZuUU
	 8VW3PVvMUolBRlmqsHEY5PSNGo0aQ7OwTowSSa9NpCi97qqf5NSCawFdKoml/3ruxUvbl
	 9xych1VIyXhR9XknX64ATJh+LOLJPWKWQvi7UF5Kz51xsfGNVdF+O2SRJ7cDCYGDOJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=GtspXGlw9gljS6v+1StetvewisTPEqpACV2i9m/aheI=;
	b=4VHHLvIIE5KMIRDtqUN3KyeV2tJK2Ay0HFhH8tfCe9zIhWFzfXK0l3EVK8mJQYLC9QRX
	 vBxcLOyI8m397q+u65Af5ioi7HQoShTZ3X55tLYq6iyRLVdFA1XyvBJu0ofPpZBYYAwSU
	 SiEDlTCfqpBl4TF8qmOjndlWgfZf37z8qdRlV3GSKQVg4miLNGNBDLETQPqcJZrVP0+Ed
	 NtNCYW0g2HhnsdJFsW1e7fjUsSKvICalhdp4qUbbHXEpAYdWTi6bbENtY1iyKTvvtoHEf
	 WF5OUzxLan+8Wag8bN2wCj4PHgZ0vGmx6Ck9ymCjwpINl1SRQlHFb//SfoBXdZdJTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fm7GlEgP;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE302606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 21:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE302606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fm7GlEgP
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-716b58a4365so1272353eaf.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 13:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798061803; x=1798666603; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GtspXGlw9gljS6v+1StetvewisTPEqpACV2i9m/aheI=;
        b=Fm7GlEgP7g/N6KoxdSQcSpv+jxaPeSe07HCOMcQigY643RSxpWWNe+VUNQmQwmrp1X
         ducKP2kHX1LeNMD3h+1vYRc1a1OGzribKr7n23+td3rSr6yi3Tnct1x18Gog3FnU/QF2
         eQraeE10yd8miT8+O/CoLEBWJujGAGTGWekxIUoke+ytY9nWFOZGDnC2djwXuiIRBTkN
         ZysWf7hgl/hLm2JY95ZN6jaVVS7dwEpBOKdUJIZm0JH0dkrYUT+egmYuYyD1UHyJ8YXv
         xKXP8lr5MqMn4oYHoQ4Qrwu54eTCZDcWSZS40kTzKrslf5dxe0/yWd3dGNpwliTEyS5f
         tGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061803; x=1798666603;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GtspXGlw9gljS6v+1StetvewisTPEqpACV2i9m/aheI=;
        b=kDumNdZ5t0chRjQKC/4Me0jpbEuMZJ3G3Hn7z9xTCwcoSdkCiWA/GJ81O8QKyKw1xf
         6BA/XgOnPvr23Dyvi/y6YnyCa4KqiBQbj75T6985vmiFZNX0/+dUPTtCdzrjznX1V/Ip
         6cHyRK5OU5qKF9KZbJi1rjVhq4foPRcDyfyuB1JySsezwGTzfx/3nbELa0KF2qiDbQmQ
         rLRlfh0r9ma5hzGTX8fdBzwfaOT/ancuWPh950DDlLM+zo85yuxzFeKZkBfIwSvDRzh4
         bwQTHNmqdhRLd8K92pNyg+28s3DEWHq78rE8LeqvYuuzCNHzp3iiOb/b22ttKdfc9aPA
         ku/w==
X-Gm-Message-State: AB4q+uG8o4CXMshmnb1pkUcB/kpEL5JZ1r+93W0rUto5DcuMeM1ZylCr
	U6clD+hk7zZPwj8QvMcKkvpcfGSptGuDP065S3SWFbubFczV/LQYutVsFi+Vf4ve
X-Gm-Gg: AZFdTZfRhsQT6Isu7/wyoPR+tmO8wSf2ONBjx3vp9x+U1o3uFWvXqcUJhRdqtB80US4
	Jaa02r2uaJKAbRSmYd4BEzjVnwIYduXq2tczF9v1iC63W1RtjRRnLUpKLm58V1g/AGEBHw6BSsk
	xRipJGLYmxpRdb+HH/xpZvou7k75dtXyAMxAtTyPEOG62nyoLykvMEvgmK3rPicziF7jq/1gRTY
	UHS5N743dI4L8nToc51EjkTd18iamM8Ps9AoD3gDJjaVurKuB75eS5j92D2hcF5bebLjh/oNetQ
	jhsn7tb5mPRya5TDuAcBvxe1SlLwjK20aWNqFgN/sDjYrMlonsKHg6+alTOxTN7NOQ6NSSFxVlm
	f3f83Lwf81edo51LpnuTIK9BysPN9yZ33yL638+lPze7epn9FElyJd99RPqHHHB8RdbrgvxZ3fL
	J+mR1x4XUlloXJrNXBGr2huOyLdBV2ULZoyzRgPKL7Z5m8FAwiixIk2QLc+X1sGW5Nl3NBi5rkG
	GBbCSPzf0JRLnFlQhYOOUj8KOiGDJaxpDZ3VSOHFpob4ahMpJmTBpiNtGcZnDT4gSvCsJmHeRLE
	MyoLVqI=
X-Received: by 2002:a05:6820:2c88:b0:71a:fe3f:82d9 with SMTP id 006d021491bc7-73ac97930cfmr4267360eaf.84.1798061802808;
        Wed, 23 Dec 2026 13:36:42 -0800 (PST)
Received: from [172.17.0.2] ([20.84.158.52])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d202636sm15063132a34.21.2026.12.23.13.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:36:42 -0800 (PST)
Message-ID: <6b2c3eea.e7863585.11d177.2575@mx.google.com>
Date: Wed, 23 Dec 2026 13:36:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9024540975286197298=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v4,1/4] doc/org.bluez.MediaTransport: Add Mute property
In-Reply-To: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
References: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9024540975286197298==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v4,1/4] doc/org.bluez.MediaTransport: Add Mute property
   Pull Request: https://github.com/bluez/bluez/pull/3003
   Created:      2026-12-08 20:40:42+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============9024540975286197298==--
