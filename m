Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541279;
	b=FxAo4rmVViUujFoMBDwOz7KGoOAMQWNXyuXh5Yegu6YUFbcuE8olTb5EJkHETNIYLHyI
	 qR0DmiFodZE0XN4iJH9W+A2Vy0bBcYZ4tuPM1JNYC8F9ck4fhdIvGUIA3g57NWz3jZYB5
	 p3mU+Cu7PDWHDxK7XLEiTqH60jvDeI9pCcmf8dP0ZCECkKuwiElK7OlH0VWtFGmxrdkd0
	 Fv3hS7hAV/72lhkhSMlOwCpGDX5/Ds2g7PNq30RT0OXLt1iG5UxKUT9KiApX6MiHdcg5j
	 plus7Gj61ccgrkAdgaCRXsuShSFbj95nG45q2NyKX1iCwVRML6SMNnngh9p+w98+oAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kAb4dz8ajCIvwyWqy3FeknTar1SkPjjRMMH9j3n50Zs=;
	b=1PPdMAECEu+uEmRcna+1rEU1D4NOFfqEysH08D6jrjJ2jifA7mvDl0UM4fwZnHjutmvi
	 zRthOIUvJlmxfjDh+QbV7gWc/NbF/vLRc8m4cwkLGxosTNIgkGuZdO/VcMIz4nEtaUlV9
	 dWDkg2cuRkiIYAAUkcFbcWf8XVB+Mwc8ZgLrgVGeEz+8bN0ZIQEdWO72oCd/cdsn35J9i
	 ujrym6AVJOYBAnMQZPhqBx3bG0tmQsYWhgxHf5NgQe2yAlio/W3VHuwyI2rPpNVTJXZ6j
	 hS6BRLxYr4B8lRgPsH5dQTjZkqx6jBDFu+B/4hwjqI+5kLbyQTRB+DT6PBf/h052fFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKB32O2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805EE606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 805EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKB32O2T
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d26094beso11355047b3.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:01:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541278; cv=none;
        d=google.com; s=arc-20260327;
        b=FJ/QH32fjJplrLzMg3LOIyPbkEyayMf4V92hjnrrIrB8fPXuRtuLCIhP8TsgarJh76
         Sd9rPQG0rorLmmu3FhAHL06xD8/YPRp7HBi2QqO3wkKzUFzyP2DR0d1ku4Qc5oHiwfHg
         fpEX/WNNWIOkIJt6mwxFZdZyeKh2syq7hPkzXPTXBjSVjHDeZcDLuJ/+/5gSHyX415aj
         yHGOL0a7vfBU/QlrCs/MCqaIrtANcAmd5WNlM1XsCjRnXI1A31KBLoWpGGrwr1zk3WFK
         u8IGN4bbxZMdE49Rqi9RzmrFsYxmLeFxEtjaJ6LUTiLQEunhJYZNPAZByY7rv37yko7y
         gZOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kAb4dz8ajCIvwyWqy3FeknTar1SkPjjRMMH9j3n50Zs=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=Du+gRT0RAN8flxkBZzP9OuLjsaScuEN2OyCR6UGEWxauaW9sr6DNGbPmZgqVphLZwq
         Uzi7ItIBO2IXpoXYCHYCbpxBFUsRV11ACib4YqzESrhN+/ySZvmu2ZCn0EmxwYjGnZGX
         EU1DIRcDLZoKFqceHBD01sXAsDP6/B+t3hsuwdRGdK+Ore1bdSS9biBgup4XxesS9A+6
         5YbKcYSBQsMU/Us7srK5x53frfMo7nlghx+ltinWnbr4XodYLXJ1gUrCyy47WCsX6CFo
         1oWasu+J5iqO73Sy1UbbmNT6FwF3IJEQuQM78/hrNY8gaaePjsvA8b/LPYBJeotnirO3
         APzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541278; x=1798146078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kAb4dz8ajCIvwyWqy3FeknTar1SkPjjRMMH9j3n50Zs=;
        b=VKB32O2T/aRHCUSGqpVDJQT/UwSQWGbzgdR5gF/oeoh5NupuVVo7F6fiOdl3S+E599
         dEyyOpG9+tZfOzcFpw1Ivkzateh5Cvq5louwW9kFV38sXImcDcfPx+aruHdY/tdINKzo
         +G3NsunAbPuhZvo+dY9mwWX4C33JwNed3PG6HOhzo1hk7+yhD8GhLIe3ur9o4biXcbJb
         v0ospwfPGiqPqkiyL+9IBcVZeVFD934mLknCiKKNznMqL6HIUwEq3b6Jhox7QXOxZZxZ
         Q6uNSy2Sqs9ZkOjDFxPfqFTiKhhId3pg78hbebGXRSVIPGsyu3j8ZsVeh0IaWpkmHJJt
         Wbsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541278; x=1798146078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kAb4dz8ajCIvwyWqy3FeknTar1SkPjjRMMH9j3n50Zs=;
        b=qWoGI7k9iLitplmoiFzWJP8OSpCnUpbiO87qyd5A69mXFQmfeZbExthYviT/MTuRHQ
         oLPruT9N9q1uZBOVaTJyokIm4qBSWASY7AEG+xDeYQJZlBk/MdNlQ5vDMnzs+o31ip6V
         SEkBOdyxEf+1azjIh6SrlGmpzCTSJIngw95g1UWzy27/YDD+RnaNCqXEMwypb3KpkoFz
         raJ0G23e+bpYgzHW0KpaHp7Q7sKxOaNwaMRx+qE2oDrhZ3Xtb49qP/WVr1kZC6lc6J6e
         SV2C2nZcecUbSYGNW6eRqJva53cs1moM76aR1Im1kRpNQuEHZAVT+/sJcIOYWjM3Lt54
         vxYw==
X-Gm-Message-State: AB4q+uH8ng2SXEdZIKnDupWLd6inbuXT77f50MzrAUnZjyvUsrtnN4Nd
	Fh4aTojXQvvDDgvhMITA+3si+ZPyrkKyp8WYzp6+/ps7BlG9lZEAPgI/imDAK7ckFtTIWLqFe+4
	b/n4rikS6pQ5pC23RZXkRCxc2ow//0g+T02fML8c=
X-Gm-Gg: AZFdTZecFQcUXvF+VGpAx1Ln/pSXJVel2xUfOlrVb2frASJdYG66JRxQL8VKNK32MLV
	rL3y4l0rzGk4u2XPwWbn3VkKFO8R3/gAqMBdEfbeI0FgwEhMPV/vAoAyJ+O5gTXZ66QPQYu+zn8
	jYa3ezlXPIa615kiYZwIsf8cnlC72JifwWkg4wRks8elMSZLshYrKiSW8VsMth4Z9pcl/vIwdMN
	9bwjYY/O5PdN6n+4dzDxUBzQCeeR21fatg3uqpUZI7zMYJanm2YaaxiiVEvLZeVEikj7m36S1VQ
	qkHHLdNtcMzZP6tgNLmQ81vUhlVx1O/d51EEEogRjNnm7h+OVjvYBz0Oaa4BrIwYtQORe5uxr1+
	hQ9tIEcYkp73vsigM+3aHTJzIk9C1b/AmOtv8wU+a2KhPGUma/L9hXK7cM34xCa1Ks5WEuXqBpN
	KI0KcNv8drKwTwjNp/lnmNWGHHkKxZKVF4RdB0XItrEfxaAh3nCFy74X/wWQJ03n5Wl00de98bW
	B7wFy4d
X-Received: by 2002:a05:690e:1341:b0:67d:ad09:ba96 with SMTP id
 956f58d0204a3-680bd49a8a2mr1304482d50.19.1797541278297; Thu, 17 Dec 2026
 13:01:18 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217110559.1053724-1-simon.mikuda@streamunlimited.com> <6b23e7c9.0c53332f.14d219.3e6a@mx.google.com>
In-Reply-To: <6b23e7c9.0c53332f.14d219.3e6a@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 16:01:06 -0500
X-Gm-Features: Aa3M54qpac9FtusGyJcgPwa-xAhuRMbtOBz82ANTxZ4GMA822IY1oigj3-Mmauc
Message-ID: <CABBYNZ+GWkx3RxcUJC-+ENtqHo0odfVdmOt1kqY_4OEbZG0K-w@mail.gmail.com>
Subject: Re: [BlueZ,1/4] gatt-database: Fix use-after-free after AcquireNotify
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Thu, Dec 17, 2026 at 8:46=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1246575/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.33 seconds
> GitLint                       PASS      0.88 seconds
> BuildEll                      PASS      15.86 seconds
> BluezMake                     PASS      232.74 seconds
> CheckSmatch                   PASS      238.17 seconds
> bluezmakeextell               PASS      75.88 seconds
> TestFunctional                PASS      1355.92 seconds
> IncrementalBuild              PASS      245.24 seconds
> ScanBuild                     PASS      855.88 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3063

Copilot flagged one problem:

https://github.com/bluez/bluez/pull/3063#pullrequestreview-6395368440

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
