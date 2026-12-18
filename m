Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622541;
	b=fd1RSvHK0G5Mtl6kH/mBnj6eDC+WeQDacWRRT0zk7H8dqoFriAm6QI/KTTi+5kk4feMv
	 kZF2yIcY9VVkEzp2aIBlDFE9l3YYHz5onxiQPnZswdNvb+cUkg9YHMiFWdZMyPDlJq8uq
	 pgVeDzJz9IgMrlTqu5dGxC+b4h0yz6lEFq0qieBvj40MWYBIo70E2QmZEXY97CnD/4o5q
	 PK1hLPFXg5Znu0ygtTviqEUL1jCkqcHjsy9xKU8K1Zk9xX/n/GUWSLjcaECu5SGN7RNsT
	 uo74L5zuu9d31/PYicFmccR2HWaxeQMgxLLLAebu9hOlZaNeMuSQ9/hf0bfpHIdu6/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=v9YrLeQoN3jpdK01Tqe3v7mBzzg4eGfflc5CP46Ov9E=;
	b=kpjeRKAi3SI6X10pv5vuswAGAAmXBw0xawJNizNc4Q7+gVOqRM+tT35ZUKy42WnFROev
	 J3Q2NkvM0XussxGbGaZYBIWG9upKQwuvAgwrsGLELtvHLxY/6NzTGul9LgEkCEroYzCOe
	 AI+wMQCoAKjO5SxMafMSTdQz873AAs9jJZ5Ag8GyU8nzKxFzD3KnnVU/7zd4cupmHmaYR
	 gXxXa/bCX8g1LsdXd/rGEg+2HwUcCfDbsd2IZgwVpvn5Bl3f0PUNGDF9KK40x1CaaCIR2
	 9MH7KUM0TO0v1V04i1MI78efAlnvjJv3aWqdghm2YkcdFhvpKpbP5mIPOq+j5B/J5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8B9qNie;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EA6606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EA6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8B9qNie
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-50e67eba848so904504fac.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622539; x=1798227339; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v9YrLeQoN3jpdK01Tqe3v7mBzzg4eGfflc5CP46Ov9E=;
        b=o8B9qNieONkk5zhyXaFw0WrgsV32mZfIRjJdU/cjOTgEHJSgGmGzwwUvTVsWDtkVvk
         /ejJwNGZ1N3cAFshr6kwm8xUOmFxS/pP1tD6ryp+OKBFkET2m92b/uVTzEF1TMdbSZBT
         jV1pWmz7swWxu6CEU7CK5Q4ZvO/4KglYhF8bBLI3ep67UcV9vzJ26XZ5uENoYXK3wlxW
         XeG/w1QJop+dsdryvoCK6qwpcyhrPGIWD/VQzY8R+RuvCqjjxojngBxeUenboNwUkTqE
         NGbl8Si50mYhW4y3gG+jq0DArwubLMV/HnsiNpFUYF+g7bhWAukw4Up24/blq3EiVpUU
         q20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622539; x=1798227339;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v9YrLeQoN3jpdK01Tqe3v7mBzzg4eGfflc5CP46Ov9E=;
        b=uFR0yqkPzcuHkF5OK5xMw0qVJQLPFG/i/rUlgGhKSgUkN4DbFtGm5/gMj0W/A1418Z
         3ROdWDsS/pgTMbVE3YWXIjY53fAoCDjOr0hUIIh5Y7x6DV3PVyH6qhsu3xFmzMhb9sxz
         Ut/uKL148Ah7zKGLgCaxjYcvlzF/f7qENtKulDBeIgRlakMGXmNEHi4Wf9l9D9lvHRYl
         IMfpOdtpr6s9XuaAGr6WKez4dv5qKoS0wRltY9OvVBMjNvwQxFKA3f5FCyiVOhx9yRaT
         84rYSCSW54WHbWrta5htDjNhy3744NcZOwmloTLFUjMtGLZqJ/ZsJFYdkpOUnZqrTjp6
         J3qg==
X-Gm-Message-State: AB4q+uGCHNIPJlTUYtyFPHnrv712mW6ch+kunm/HodQmzuhXr0Rs0fRS
	ijsrqC7hh8RQDu5JH7zlP8XMwMQ68jAjeF7j+KMy2V/WasxW0kspO0ddS0bv/A==
X-Gm-Gg: AZFdTZf0kiLcZEsLszvyf7hLFq057Y6a+nOel+GgqNyYpYNucZ9Mr8wZD8GzCRE1Qw+
	NXO+stYOia1kqrt2e6lg5iyunnfHV0oflE8nA2/rqfZ8hxPGfpcR0uYgv7R96rGypieEnKgi6+y
	KIaygdvUgP1meGshtIXDV3Tyo6sPT+TEKKG+uy8858OD18jUb2AqOm25vE49Rxt5/K4vzQYd58o
	Eg/J4eIuplp1KV2LY6H/0ESCRjTzM+iW+g1HGuxJS0Ug84KbKQYSU0XIWbdfVve5+pf3r5NdRgP
	cNnOAJE0u+CVMTwM5ffKQF/Xmc3Ki4KpDAJIMcEGc6PYJjX62RYaWmW6JgKeCuNcySIT08/lGb2
	VPJz/QSstEcttqNVVNEybEA/XVUz0Xcoxqw/JrD+rHoP9Khft4ArpFaNG/PcPbqlHL5N2Iw2PZw
	rP4EOIxMresa9g1VCabK1WsTpj6gMGwW0yE91Epas8Z7m6+lhFWSfDhCKJb7B9YRk8qo/V+N2bV
	ABrrGwlFNOeXH7HfcAOauvhDMy/WpO+9u00LtMBKazdAQUOOoWyWKOpam9KjrpP4QgPjTYoBLHX
	3J3XZm9bfFCdbiSgQaE8P/fjT3abtw==
X-Received: by 2002:a05:6808:15a4:b0:4cb:f21c:a794 with SMTP id 5614622812f47-583bfafcfe4mr2481047b6e.28.1797622539445;
        Fri, 18 Dec 2026 11:35:39 -0800 (PST)
Received: from [172.17.0.2] ([64.236.161.36])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf607fsm9832556b6e.5.2026.12.18.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:35:39 -0800 (PST)
Message-ID: <6b258b0b.78f81aa7.1dd0ea.d0ce@mx.google.com>
Date: Fri, 18 Dec 2026 11:35:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8583394644670016776=="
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
Subject: RE: [BlueZ,v2,1/4] gatt-database: Fix use-after-free after AcquireNotify
In-Reply-To: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
References: <20261218110025.1393196-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8583394644670016776==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247914/

---Test result---

Test Summary:
CheckPatch                    PASS      3.91 seconds
GitLint                       PASS      2.65 seconds
BuildEll                      PASS      20.99 seconds
BluezMake                     PASS      322.07 seconds
CheckSmatch                   PASS      334.44 seconds
bluezmakeextell               PASS      102.77 seconds
TestFunctional                PASS      1859.15 seconds
IncrementalBuild              PASS      332.46 seconds
ScanBuild                     PASS      1236.05 seconds



https://github.com/bluez/bluez/pull/3074

---
Regards,
Linux Bluetooth


--===============8583394644670016776==--
