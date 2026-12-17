Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545277;
	b=KCfdGsBQmzosZmlCbfLVw7xvnEHZpu6S3PP2GytO/lMDVYYFHPre4Dz7eeHpZCaPUcR+
	 TihFjKgoUY5eKG0kEfzbSBBd87wWspa0+FGHFxqrogD6jK372aTa6P2rRT63/XXurK6rJ
	 Vyc2+2BgHYc216mUuVi8QsH3Gj7u/NfOysK8C4kBjxVndHnikR9YBZaZx0PjWZKg6Dy+w
	 pA1lxhFY6nvw1svLOaqEIu9y3uKHB9ln7u5O31I5x02yaSfaRIBnG+OIGezw8oXT6wu3+
	 5xA72aZCwV8biZrDc25e2Ud+4cwi2enbhn+C7+FZeTP4chvugOoS1hq31GGgqNQYfvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4jSmikwNilMrxvA0zu++W5c7FqNyN/RX8Kk+KxAaGzQ=;
	b=d9TQzPi5o87fspj5aouVeqy983BIRmxiFYQaiv1UgqvRyjQu+sEqsvdCjDR9SNS8FJBl
	 7H9adKCbZDX4NVAMewusil71MlChAV3E1/bpvp1lE5jzwm5bfyls02XSnPAHmAePkdd34
	 38piQMUE0ZECHDvymUgVuDQZLkhx/Nh+eyPqRA5YQeAGBodD00hLJ1CFJ2Pz4Ftxx9J2H
	 IUWklXRCNVmjwCk0jOiAffCfGzA7r7GuLAK39RSqD3zhtEzUskPkAEx7i5TnV5DhbBBAJ
	 N2/gH7jVVED/uONMcNfYQqIieXkzXx9Pxp9B3sJUyscNq6e2bhKFzy1WQ2Pug/he/1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxLrRYH7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61471606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 22:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61471606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxLrRYH7
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680a8ef2164so1437872d50.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:07:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545276; cv=none;
        d=google.com; s=arc-20260327;
        b=SS88z0d/Jzh9U3ERCTUcmxooKx6Ge+M5Wk0ylGg78njBZ8C78oxQBcpYwsNOuNuxp/
         FEVb/Jk+UzfzI4xiwhsVIh53X6tyMazXad/RWv6GWsqDaaOGRcx4vr3QU/xtGNZifddv
         j/lFMaAkLA39jIr9wznuMCn3TsjjoifU+V3rPRwLlzcAr9K1ZNSKrmS3gPW1uTCr2D4z
         Y9YP4SU0FwV83BXKRMYMNvBvrtqScFj/WKK4RTMKj5MCPQZy5Ygqz9mdBqOD5z77zI/E
         KC2rOM6c+JyF6/xUhn3OZa/yBaa0lljnmlUbdAJ2hpKDLRH6NE/PeGlduji0Afjku2pK
         Gi0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4jSmikwNilMrxvA0zu++W5c7FqNyN/RX8Kk+KxAaGzQ=;
        fh=zZavmxepIt/MtjzcEFruGylFVwKNWDcEOr463k4aO8o=;
        b=KYMG1l+eJrQ2nvZ8cmUMj5WjwuY+LZxuNs6zCDSfc6e/VemfSglH4WljjkbVV8qeZZ
         v/JeoesVqQ8YXb5Q4fYaJCHfmMToHjasuGfRAqWYItzyprwrDX2mTaTDkQmo9GZQ8Ups
         ej63MlTpMO4rKNZqaUj9/iAnys/ab4aRN+3FFuuOjsOh1KSywrhA3Crrcn/Wsa1vsich
         hfTG+9mouO2/D2Se0JuU1JxUaxEhR7t3BdHC0Vg/2oIIgllv7MtfyHnLoXfmIslclQdz
         h4pmBJOmxlPXHewR8ecNViH3esQUgMOy+GsHxiPNkZWoxLuvmhWI5YHZnmI+6Tq6ncAU
         mltQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545276; x=1798150076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4jSmikwNilMrxvA0zu++W5c7FqNyN/RX8Kk+KxAaGzQ=;
        b=mxLrRYH7hdJ+PP7IOTD7gfudyjxM24V0ctXfcL1RFFq+QrEg4aipQl2VTY6M1G9qkO
         foNoC1g/8bd+Vp8lGwKBJi+vCkCvFfe2+nvldm2OYv7K1jpulITi/P8iB0dqggvOqDZK
         v0P7sRnOpQJNUBK2IbiVd+2+UHvKnC75fJL/dBcaSNHzpPbtVCfHa+SGFhI4KwTygylE
         tsZs3AS4/i1IpMKE4XnnXOE5ZHChFYNbbRbkat5y4cxDZiz4bB+hJIpMwihzEYlIEEjV
         3dRV0bVQHdVO+MWxUtctmfVLWHGxWJ7tmJjB7TW7bFNi1qjIq4hL2ggVA7pgZRVDLdmc
         02Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545276; x=1798150076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jSmikwNilMrxvA0zu++W5c7FqNyN/RX8Kk+KxAaGzQ=;
        b=i+Q/LSvNwDTEvzW4HHzSw53qHq/i60d00SyIyqnZ4okKoDEuj/svW4c7YmDiakEy86
         Hi5xYujvczSiZW2gzyN+zA7gueLl9gWbCkRPWBUE7at5qhXp+DqAxzvSwU7tRSSuYeoa
         2md4gpA1PgK858zKLvl+6rnFup4daXZv9Szij/12nGE+Gm3eiOwSA0plRQrqYBa3oJi2
         U+j/k0s+zfXtXnnZTCRRxuUTAb2+lxjcUvhO+z715w0NOxWdM8uNdwGveTtJCxZQvPQE
         T6aAlAosgAy4EH0cqMu/MHxQvR+LyCgfLj0wmYtYeODAIMUa04e7GGaoCXCnJsRJooUY
         Ly4g==
X-Gm-Message-State: AB4q+uFs3pCcMHoYbx4jwfPF9cy0PKDd3IExdyXnc+kg4bbEr29dC1QC
	iJ6bRU2git8fW29u3tjpDNomeRKqrNd7wPZirqTcoRyvWeZfZpi2W0NHUlMu5g+UjPvQoViRSxP
	x2taQu90N3NZmcAFiz49X8sb6sPNP9MLiusvv
X-Gm-Gg: AZFdTZcfjyHNewWXxbmjZz8Rvsi1Cd9iA7rpSHBQT7s5NsPGvNNQkedLBmHqObcdBbA
	TuUqycrvyncLErYzo3va8/jygwx98mXY7QhW1fJvQiZm/Ywtorn4NFpWbJurcvINP3NnUZX4B2f
	TQnQv0kgCUdYTgYWEbchQFYNcEV1TE9t1bCtAhEkkIkfscCPt1VOlCdKp2nHEmqvMV47TRCf27j
	zyjeiLiN8Ee+UMsKhIDPz07cjE9zmgfUTX0tGorXxyLe4Q/W08ity3M7oM6UZ2ENC5FjVZVrE7X
	GcpvdEkzl/ynvRlAWKbz9SkEnImBFU2GiJgUjIJDiB1Y5wjFPTbd+6N03ybyDizD9LlD0cV4rrn
	WTSNhGkcf0NEHYhmjBLKRYmEkZrDCiKFLg0VmBbSOdMT9OWZz6KyKjK2cDWBIBTmZRFsI23i41v
	RKfTF4+FORja3Avhr3satk/0NKUqskk8cTuO3lX9P+7nPz8OTHsJnswwDRbeQq2Td9QVu6VBCxd
	HPojTR5
X-Received: by 2002:a05:690e:1407:b0:67c:c65:89ac with SMTP id
 956f58d0204a3-680bd5bb9abmr1374966d50.80.1797545276426; Thu, 17 Dec 2026
 14:07:56 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-tr_vs-v3-1-cd5a22a86546@oss.qualcomm.com> <6b206c59.202d391b.e6df0.765e@mx.google.com>
In-Reply-To: <6b206c59.202d391b.e6df0.765e@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 17:07:44 -0500
X-Gm-Features: Aa3M54onLmN0GkvE_7c1P6sJyjY5Zq3qfbwdNsIjJpISHVvLeaBWhFZjRDiO1Io
Message-ID: <CABBYNZLd71noOLWjdK8dJAtk_=q9Ys0D4P5ipUWAhQDOSsKs4Q@mail.gmail.com>
Subject: Re: tools/test-runner: Add optional log path to -d and fix --emulator
To: linux-bluetooth@vger.kernel.org
Cc: zijun.hu@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zijun,

On Mon, Dec 14, 2026 at 5:23=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1242876/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      0.89 seconds
> GitLint                       PASS      0.57 seconds
> BuildEll                      PASS      13.74 seconds
> BluezMake                     PASS      208.14 seconds
> MakeCheck                     PASS      12.74 seconds
> MakeDistcheck                 PASS      105.09 seconds
> CheckValgrind                 PASS      254.46 seconds
> CheckSmatch                   PASS      184.97 seconds
> bluezmakeextell               PASS      65.90 seconds
> TestFunctional                FAIL      1028.01 seconds
> IncrementalBuild              PASS      209.52 seconds
> ScanBuild                     PASS      716.44 seconds
>
> Details
> ##############################
> Test: TestFunctional - FAIL
> Desc: Run test-functional
> Output:
> FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts1=
4-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
>
>
> https://github.com/bluez/bluez/pull/3045

Sashiko flagged one more problem:

https://github.com/bluez/bluez/pull/3045#pullrequestreview-6400281033

--=20
Luiz Augusto von Dentz
