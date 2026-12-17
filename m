Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541595;
	b=kSN59+Hs55U3+fZgetMjZGcujnWUqvhALNBFQte51I3H5DAJMgJHx0J+gZUClomcVbBj
	 xQqzLo9Q0A4AEPl4voijsLxgyAD79pq+1KhrWAtkgGjgDQfou5wGKFNh9hF9Sw7gsf0Gl
	 TCcfZYUV4SdPAInBkAfu/p1PKGl3NaSRune2rB3lEKus9RDKa2uimZhp51kAG3fX73ryB
	 5puRdQVLS4vHlFm7voLDVQTsKtPUtu7vWncQtmFZ9X0TNrE/Pp0qhx27gnaBYH+aTFfie
	 +HSkRfwcmMPDA2oJQlOkBtBHaCo9RdkAc8heTMsa36TQv/sgoq+70gIvsTztYG06ZsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6giCNzAEWk4gx46LOw1oS8ABHNrm5s2nPmBXX8pWAzg=;
	b=vi61RXulyUHP2Y6uozDe9yhjIFxQK8sp7Wdr+XQEDoFVZOBGygloJJVFRgF40Y7tXHZn
	 x4oHT0/3CraZph2MrCJFgKI/PzbqEbE4WHHBa6OVOEgpNMiXwzx6nJTVVNxsuqq6WUq/5
	 6whWXTFkgqlyTgEUf2gG8i0XvEl4OYGnhx8EtZ0X2V5RkyH4ii0Wx6s/0UgYQd9hZcHkP
	 g9zddmuN9WkIBoeYJfPL64iGgJ2gSeXF2ennEcD49zrOc6cfy64DMTEbUECXk+ei89uFg
	 gRQk2miLylcuBSVC+A1K7rp+cRAGmrFD4UJKtfpxp2YIwCMsGxldaw6IclBrI8kxUMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EuDsXM/s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D624A606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D624A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuDsXM/s
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7bec38038so11858287b3.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:06:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541594; cv=none;
        d=google.com; s=arc-20260327;
        b=EtyzB33lIEdEi7bh5p+ctcZun6jHZWBC2dUHZ/ohE+ZvhE+fAgcAf9RWe5BDXgKZXQ
         FdhiE5xPDxZBkyK0lU6zYjqTvdizDchOKITjSooLn8eYOHHO9Lc7JR96bzbnorOfAXFk
         pBRUp3Ckte7GobIXDje1hEdIKOwV96IP/tCmD1pb1YF9qMwmwmxQgbPRaRurnqONLJED
         sIw4R1YSQB/nDrJt2Nge6jO17Y1qvRa/Jf+oK/n9d8rLtnEnBS/CWrRZ250qBvnMS5Pf
         K6iCIGTq3P+ded2BX3iaf0NJorahNpmSluuFEhG/XwQHZwxROI8giiNnX4UMRLAIgcGH
         njxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6giCNzAEWk4gx46LOw1oS8ABHNrm5s2nPmBXX8pWAzg=;
        fh=6Ejz2qDC1kzAz/SGTrdN+HkwL3203PQPsV+Bv5fThMU=;
        b=PF+YJfFFcXLvTJSMf0scwfgtALE6WZMFa094uuwP5Yd0wYvAv60uRcn+b4y0AWXW/+
         DhM5FsQDAJ5grpYwmCh2xMaGbaiNmiNnhDIKm6pzwCOZ4Dusk9iE3oCoqWhz3YpjqmwX
         /yZMX21zoASMsYThB/IuOrw1YwR0vnUGL2fkGu7Zz/GHTlo5vukJVJ/fz9kzlVom2KkW
         U6ScwsUmcnB9jI5G/apxVqKYdlEA2+ekR5iU5CbQsE4NPQXdfYmLOmS49y6EwgzZhUx1
         0bPTzf/mX3B592DbpCjbn/PhxsEVQ4MzkX39bz65dsZmpoP2btMo7IpfUAWVYUfNs4W8
         Mzhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541594; x=1798146394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6giCNzAEWk4gx46LOw1oS8ABHNrm5s2nPmBXX8pWAzg=;
        b=EuDsXM/s/mu4H5hGEKgSb+3h/bfC8LIs8V2J5k4H5m0NW9/v6KLxNzHizUfhE3xqvC
         NcGPcQoB7GUI0fJ7rfojVxs0Abyow/Q2LVOAQ8QsMyjUga+gwYgrlz69i1J7yfYvp+cJ
         IFsdC+S2p2m0G3lQpSSmiX2jK6Ec32eQF8wqoe+4zpj+OLUf9xT5zoP1qlG00g0u5Xl9
         DMVc8VHVzH4ikyNcC9pmKSgb9JcoQBh7xtpPbDsmVC64uvuknR3STIlDR4Zavx4KJcjF
         Pbl/VZJ+E4oQ5+VaChU2ZyySmoHWXUbQ3Zv+F6XVG/NYJHyP1bOA0tc5thj/VSDOkHuX
         BVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541594; x=1798146394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6giCNzAEWk4gx46LOw1oS8ABHNrm5s2nPmBXX8pWAzg=;
        b=l8lLkND/NdEMpY4cJ8wwSJTfOHXqoF7KlV4QUP2plW/nwdJUbHcgFVZrWAGquYvVXx
         ajmwf0d1s/9Neu6keXenL3LruAKxUm8d6TO7MGEUtwDf5UfmERhgJ+8QPHfGJVlRuUAT
         vRDGPzkG3X4knbJpkVE61AvCpsxkAm/CkOVOvTshTvBVWauxDZv8CFyUTJ37Wc7B2v+X
         VpyLWM6nDK6nCdxNYnzHDMVU6+ETjp1dePeUV7oKsBWgVaEBwDj4XjT1riLkxLewfom/
         qbrNg5N9/DVv1eHoW13krfdQDpbEmXcwu6cEhDUzZdZQvvTr1cWQ/91ixPMXhtIry6uY
         aVCw==
X-Gm-Message-State: AB4q+uHJPWUrkYC8vPMpDoJ9//ZMzf7hhx69sxMuyIby9gSCfH7bJhfg
	BEcT+POq93y9LxcVf/ZsE0zq79UwvUdqyUfkTaF1CKpxnmvDJk89StA6yGEgXtutGhy3fqJ2iZt
	9jfPBa1N6z26rT4SGhZeq8kb55bblSUPIagcaXIc=
X-Gm-Gg: AZFdTZe4/92FoWxnEmB/WjQMIPmjHj9l/TE0sDGzsZgYQkwqsjOpxbvvJEM8BSqTv/D
	h3VnOT2QxPCtzi/eM3YNhATx/YOX0tyaKuFO6CXOquq/cFpP28ImI5NvbqIx9l8Uj5KmJ7Qq7vy
	MKwu9ncOrmXt7ZD4/shXMqvur1uTKvcOubbHtRV7tZF2d88zhXv0wFaqek1Sg9cUblldJmrCo4P
	M0A6EiopBYzsQRDHg6Pa1c93xqxAfWOSnHn1+3Z7U760aglpTaF0F5U38u2W8Bp8PKgWIHl/vAd
	lMgIJjK3sFrZ93kDy7iWnoagBVW5oJ5Qi1pnBH6CRCYkDWiKFQGWxkFFpTIZQiT9cXKWS//NLED
	tOSlxYMGAhWzU1xF8+qWp5d6fvkBXbMcJroFu0kJ/0QvWGMVVT8sfWQdgn52V7fhsCacv8Ojq8y
	O2xj5jFCHnueuK3UxE1nvHdbo12/2z14LJOW+x12i51MVxSC8iiIktJzANEISzoW9sZccUDnLZ3
	mWojv2C
X-Received: by 2002:a05:690e:118b:b0:67d:9d2b:91ab with SMTP id
 956f58d0204a3-680bd5d88e7mr1398198d50.71.1797541593836; Thu, 17 Dec 2026
 13:06:33 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215072849.2932468-2-frederic.danis@collabora.com> <6b216ba5.02d28638.92974.4f0b@mx.google.com>
In-Reply-To: <6b216ba5.02d28638.92974.4f0b@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 16:06:21 -0500
X-Gm-Features: Aa3M54oYR5xzHuJmIuW_jXude1twsv9LV2uKH1gw3uE4MpXkCDzHDc00InArp7A
Message-ID: <CABBYNZL8uVGjd302qG7qhWthKzzhwx8E2zXwOiMR0GbdWmX5=w@mail.gmail.com>
Subject: Re: client/btpclient: Security Level reporting
To: linux-bluetooth@vger.kernel.org
Cc: frederic.danis@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frederic,

On Tue, Dec 15, 2026 at 11:32=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1243862/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.73 seconds
> GitLint                       PASS      1.25 seconds
> BuildEll                      PASS      14.83 seconds
> BluezMake                     PASS      208.95 seconds
> MakeCheck                     PASS      13.45 seconds
> MakeDistcheck                 PASS      115.12 seconds
> CheckValgrind                 PASS      246.79 seconds
> CheckSmatch                   PASS      192.36 seconds
> bluezmakeextell               PASS      66.09 seconds
> TestFunctional                PASS      1250.59 seconds
> IncrementalBuild              PASS      199.38 seconds
> ScanBuild                     WARNING   665.49 seconds
>
> Details
> ##############################
> Test: ScanBuild - WARNING
> Desc: Run Scan Build
> Output:
> tools/btgatt-server.c:1204:2: warning: Value stored to 'argv' is never re=
ad [deadcode.DeadStores]
> tools/btgatt-client.c:1822:2: warning: Value stored to 'argv' is never re=
ad [deadcode.DeadStores]
>  1204 |         argv -=3D optind;
>  1822 |         argv +=3D optind;
>       |         ^       ~~~~~~
>       |         ^       ~~~~~~
> 1 warning generated.
>
>
>
> https://github.com/bluez/bluez/pull/3053

Copilot flagged one more problem:

https://github.com/bluez/bluez/pull/3053#pullrequestreview-6395420366

--=20
Luiz Augusto von Dentz
