Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541423;
	b=obQrhYvPcuL3Hf4ZQtkkKtdosPE9VftHIL2bNNQTumK0vVoWkZJtWsuAWp2WTp3Ta+zF
	 52/YeaAPn8C/SLfXGQLEqonbIGMbFJId1aJkt2C2owwW1dzdntU+W4iHjJ0GRoab2XPqE
	 JLjVGp2R326F5bIAplWBpReacsgdS0vUel5BPKLUL87+t4Y3AvCNCOasrD7XlV8BlLDwK
	 0n1+9tt3+0MNxipvIM6VAdmI85KPdEjmd9yWkjE6xkq7VcBOIjIq8YzjnHSPyrNLf4sz4
	 knkYhTpcvdEYg0C9W/Wdda+uPQG6vbnKYg19ULWe9nOPBpa9PY/s1dl+oOR/fBoUssQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GRbylrjs6olPu+D1U/6kKN1AEpk4FZFq+mTV0RJt/A8=;
	b=tfS9DzF3kGrGutj3sX6lZuNERgdG84bQSUuRlI7fLcKGv7wjNkIWdV7gGM2MOLz7hb0C
	 iaItTEjJsYFqk42BXOSJn75c0iWH4Nlq+zT+pbCTD+sdgau7JxoqBxQR5BS1PIQNUogyF
	 Huvjt6ykbqc6po+op121IdCJcIqTaWUmjL/qaqlqBliHICsOMFTgMUAjeMcb/EZJw0l+A
	 zAn+Xs3IOKEP6ilOLAUpyVIOfQgww0IzKWuFPfPJqT7h0McCFcLePt8mIJSjDK0X41AgY
	 d8aB2FREk1p5lgi86dmsiuXDyZTHqYg8C3rOmuOo6v5/qhU6I47nHW/Ni3Ba2oT8V2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqUkUhQ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8556606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8556606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqUkUhQ3
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680c0245f7eso869275d50.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541422; cv=none;
        d=google.com; s=arc-20260327;
        b=WB/+mn078r81iFVZzFh9zpAYmUTgckmZTR9LkvqGG/yPSCWQO0ssZou2XFf75MxCzh
         28qhrla4BSMpSm/D8qkvCqUjd8zb0LshQ9nWlt2un2WuzxdzwE/NnHnxKQceBvsplG8u
         iq0Ex5EqOBFLqvxr4qmeiMWSR317BoHPIX7uLmQu2v8uDGuUqyeLYPS0OREP4/Ae7WuZ
         Os1K+8OiirPraEo0KuFXNqL2/kfCO5z989ckiULTAxVqPlAqCwezn4K5T7PEcKVdDgWu
         H01yFvIlQk+d9bIfQGYXT+qaMDhhhTyq1l6VE7I89f8FMem3H/KAClswFF3I8wlfffPx
         aggg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GRbylrjs6olPu+D1U/6kKN1AEpk4FZFq+mTV0RJt/A8=;
        fh=IgTCt+NBTgKlu0vdfQsF0vFK76p80rYjoOPEzXP9o1U=;
        b=YolqhYaOYoL9d6pZ4j6kTUJHvwu9xpbTx64qwXEZ/yjXjs+Gxukcwxbxq2GEJZF/dy
         zqkcg3bhmZihIwClWuem7JjQYZk3P+q1FN1yM+ZivZtssO8U3wu7cpiaVo7Ip4nnUDFX
         1S3VIM/ekfSO0pTLmOYiWHHW2u4AmZiXGiiK+F6M4ZAuweHK30xx2CS5U1ZsK85yHfo+
         e7Q7uZFNb8OCIcxaaWE2mL5zu04fXcWJMz91rYK6Qr6r3jerzxHAGeJGpv+ZXvpCGTTi
         wxDVMXXYRtzMf02oHa3EwZqY9SnhXS20f1WHtqfMw+qwwzF3ul0itL0d0Jb6P9lCLR+k
         sEXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541422; x=1798146222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GRbylrjs6olPu+D1U/6kKN1AEpk4FZFq+mTV0RJt/A8=;
        b=HqUkUhQ3jFOKtrdhyxGjofFezVsFL2hreXVBZ09Of9/8K/8s2PxN6OYZ/DoL5W5DXx
         Z/t0nhExJZ5H/TzC8FaINr7IrCFaVJMxreCdeQBG/D59GF3dLTxDHaf9WuGxwgDceMQw
         zsrirttNDRihdIiJwuNG9nkHfp8BW5hsr0IN3QJdAEzzL+HCEnQL6zhKj0RLmuCje9F2
         dwp5RfX6QnisI6bLjgbFCS//8BxPB+vWW3x87UExJxUWFme75dxG00xd59INhJabT61H
         Do/713wAlhqpJT+6o6XlFKRZ3Y4d2MPajT4oe4IGUdxrLLTwSm6JNEkJtCme4mAwoX9s
         Aelg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541422; x=1798146222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GRbylrjs6olPu+D1U/6kKN1AEpk4FZFq+mTV0RJt/A8=;
        b=QMXc1jiOgKB6P9lJVqiSCaWMetWV4heMvEfpCSA3YWLW3WX6WkEQflx66Gg5Rb92Zd
         ycNrObjDbz/kMoRHkz1KNLuZwPSW0a021rdxziBDgRQ7Uej9DvSM7bwuI1u4VPRGJ4JP
         CogI29YH+QYdJZkWi3wBe4a6GnCZpuD0m4jKgEGOjV2fMhDAWboTgxpd2X2pOa6LSvj8
         Y4OVbfZEH5SUy7eOOQ2yhvolYW4pW6x8Qac0mErMsHN9L5gn63g3ig7ybBLsCNLhdjE3
         kK2vI8epoppX5k2P+lCiov73kv7msmWQOi7hJsjUV/aSqlICYOl1qb7UwWzNMY8kUbCV
         3yWg==
X-Gm-Message-State: AB4q+uEDu7GRKH2mvSMaI1Wgrsr9J604MGicLrwVh/fxiP3eUHtteXyo
	4fQvqziDyQUMSQ/5invpCioCLsr7pzy0oqM9RJckwOomqa6SGUDlyGXaNBwCO6RGaHnW3ptYTpI
	q2YIuMoT4bX3GLNt+AFzQSwi05g9lKX0hr9k+yUg=
X-Gm-Gg: AZFdTZf2Q4Ti64qZrY4SrF8rEy+39MN46cWbgRpb8jleMDsXJuHYH7+30EtFROXjfvL
	yUycdovKFRc/3IdUw4TGfsB2tj6m75+dG1rBki2koGYMrvQY67dx/3n1m8UMmGfkIGnb4VUwppz
	/lGpBBsh8gphRunLm/9HjI3O/73/s4Kz7YlxAiHVnxxq7L4XAduL1I5x5/O2jDC9ibkVJ/1qIqi
	Jzghndv6Q/CJMZ/D8dzNurAMMG1eUwYZCrAOLooracsHhS7zQTf1KTudzTKzWNWhb+olmM//lWq
	tzs4iYOw2gEsOj3sNPVyKMEOZKuGVZV/TN2b959+CZnKRSPwM3gSRuukR1pnWujswxYYyH+2H5m
	sdzs63RybBnxnO4JlNslRk3jByztOzp+Qu2KdfR3sKJL8B/DA35B+rfTNtb08zJYcqMyUhZs7/1
	gt+4cPeWUFaLxqoMK4q8V+9iMebdkSbxEA0vFkdUmVzJOB6HjrkfRnjwVk56Hl4MJlBQtA2JS8a
	JArrEbfnMLudSs24mwmHTOj4OlLfw==
X-Received: by 2002:a05:690e:400f:b0:679:a65c:5a98 with SMTP id
 956f58d0204a3-680bd5c4e17mr1090275d50.59.1797541421648; Thu, 17 Dec 2026
 13:03:41 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216133826.4013638-2-asbjorn@hanafjedle.net> <6b22e3dc.5179eb23.165103.ba42@mx.google.com>
In-Reply-To: <6b22e3dc.5179eb23.165103.ba42@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 16:03:30 -0500
X-Gm-Features: Aa3M54qGBgGySgKkLXSY4ekFV_g8RFlCnCgCO3UNceObhF0yxQ4xh_cHlW5jzZA
Message-ID: <CABBYNZ+6T-1HF7nSieUWooUF-zEhm1VLx4Rxhs2nJkeq1LqKpA@mail.gmail.com>
Subject: Re: avrcp: Cover Art in the target role
To: linux-bluetooth@vger.kernel.org
Cc: asbjorn@hanafjedle.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Asbjorn,

On Wed, Dec 16, 2026 at 2:17=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1245467/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      2.91 seconds
> GitLint                       PASS      1.52 seconds
> BuildEll                      PASS      16.30 seconds
> BluezMake                     PASS      237.38 seconds
> MakeCheck                     PASS      13.96 seconds
> MakeDistcheck                 PASS      120.60 seconds
> CheckValgrind                 PASS      288.71 seconds
> CheckSmatch                   WARNING   240.83 seconds
> bluezmakeextell               PASS      77.79 seconds
> TestFunctional                PASS      1375.39 seconds
> IncrementalBuild              PASS      276.00 seconds
> ScanBuild                     PASS      895.14 seconds
>
> Details
> ##############################
> Test: CheckSmatch - WARNING
> Desc: Run smatch tool with source
> Output:
> src/main.c: note: in included file (through src/device.h):
>
>
> https://github.com/bluez/bluez/pull/3059

Copilot flagged 2 problems:

https://github.com/bluez/bluez/pull/3059#pullrequestreview-6395422318

--=20
Luiz Augusto von Dentz
