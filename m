Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141579;
	b=VFoXyDF4nE3JFaAIqcDY2VoD8qKrYC2rpky4wqIppJcAa0WyxaUjHydz1wT3qFnxMDjZ
	 GzyyHQ0WsSg2PtNlIuxyFP18IuzAHkxGACguig1t4+tKagMGZEB+jcL/auCx3284fMyp2
	 /srpSu7biMrlCYtLRW60h7bOvputFz9a2ADf6/RRZB9QVbbm3YZ7bB4XFXxej1qfB9q69
	 AAV0xsWC2GVrFTZpYvnm7TCQjG97h0hDi+eTRJNPU4AFvzTz84MmXwdv4Xat8flnnsOIM
	 AywEFk5BFvbNU1GgqO1a6B9YxsCii2eaSycBWKvhPxO0EBf1tYNfy47MRq7uuCr//7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+eH5TtGTrFdX1MGjl6P0vYNXoEVAOhVgweHYl/dI+9Q=;
	b=g2Dq9lveaVOOeE/117+H9b33dawEqq2r3MNH7rtxUgpGa+ZHjNQyMSANEKG6Kj8XnhYA
	 kt/uNg9b8+ynmT5Mup60tZgduU3x/i2XZ/1hHYx6JQN3lKJBmR1T/X4a/mGeeNzJHftWl
	 J7sbmau0bD1Mqw26keS7zgfCazw7HU8lfafqBGVPol+ZKOjOOqrZbQayLOckQL7veeHPt
	 BPUmh899h9OAZglJkKcu9Yy8cujkzIzqd7zLL2aKmXMykp1WQ3HTTLG0h9MuSkKJRi1p2
	 VqRQjsAlxzi9QUMhv02kCvpyWu8GVUUIkzT9tGYG4Wsn/1NRrV8nVNAUOOyD0WoqDGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftFPCwQB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9294A606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9294A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftFPCwQB
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67be9601f31so10332737d50.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 08:12:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141576; cv=none;
        d=google.com; s=arc-20260327;
        b=pAfVh/2fx7OE73i53O58alDEdcRCRF6X+r+HbvmTblRXFFA6uxKkTX64vFWqjjTSkw
         lMROK4EA0C2AvUThy4TjS+3aaW7FvQwLbQZJP080gvNO/eTEZeldrlarEhUQXd6+w2AG
         kOk26rGfJGBWQtvYNJSUOLW+APrWq7Mpnp09FfDGC6nzJAnSTP7fufta95ynSaSaul98
         BzTRc2K5W6Ch1O+CNIMrxu9eccm5DjfEkL5oLfMMT0eJyl1V1qA25Pthe8GZnr99E19l
         NEWjlUe6nOPem08ORwJO7+3/oHEhMDbneVj+5XIFPWFTNgONBembaB0zbVAcYBh1eYNn
         RXMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+eH5TtGTrFdX1MGjl6P0vYNXoEVAOhVgweHYl/dI+9Q=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=Jl8nvi6d3C/laHVKk0Awte2iBUcPINdWHFoRm8Eyr0QbDBdNDhL4FbpOSmAf/AS3Mu
         Cxsp8CEw0lrE/RPr63VyYEGvlLaIXE4otLkhCxOXnI4Macuq+tNbeNJzeYGlfydGzWDP
         sGS5xul54xtd872AtSQ3lD4QOSzOTur54AjrVSTRCGs9LP6xk9PSZhwgJnPAr76//JJb
         FO0OKf4JnlzfAPLXHXLmjPXeKv3KJyc4ZA4OhBTuTavywl1wibzMJUguiN0OKIDHHtwS
         5TqZXUg1Ta5VTOmUri9FRiQcj4ScjyI923pF346aBXP+FL5d6HHiSl1WLqllb+u02Y/e
         14RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141576; x=1796746376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+eH5TtGTrFdX1MGjl6P0vYNXoEVAOhVgweHYl/dI+9Q=;
        b=ftFPCwQBMy5imQ/6kM5Kt5pUpyYjVpRcYHsmLnzxxftxEBD+TYZVhHqxazxjSRkyuM
         0xeVtHQGAHT68KUv9yzUnmVHrw6RU37ysir2MPnpA4W8eUOcOFYgKGLZ2fmfBzm5zjVL
         l+IbImmZgP9TsT81gUXV7rb/LThQ2k8iJtigqN3DdlQggC/jK2J1JRTghFZzamG1TcaA
         ve6HupLuGbN0dcLhOqCBRpksPSLi+o8XgZuMgMtyCtQb7Lb6/DjvTfHpMO0GK0h8Wk8I
         C2WMDt/OnQp+9jSU6CZuZRJbUOS1Q2k1CPJWrOkVYTg2rDzvZkxgju8y35q6MqACrml0
         QFbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141576; x=1796746376;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+eH5TtGTrFdX1MGjl6P0vYNXoEVAOhVgweHYl/dI+9Q=;
        b=kM0VHbxYgXgJMdCR52BKL53YRbBMxiKbtQj4pyF47bPl2V3UX4Oi56tiWM/a41QYoR
         QZCARKwB52qhp34QiDjRrWEZID9HytEg4tCLNJaKjI8mIuC9LcNOjVBUQNboEtBNvy3P
         HftShaag84KMpNwtyglc/O7qUeIb4QJX1l9hZSs+9JsKhwj1qQxB3z5toriVI/90ppDN
         EFtwVfOh/e1EgVvmOHeUtJNalS+eqpARUT1lqOHXdA5wl7thFlcBp5pMe1dnqD0DyJ83
         7P72fLMNuA1UHVlUOwcn2J5VXTDvTh0sEvMAIPZNscQL5Ka5hDfA3BWAT/EAA8lUiYna
         b0og==
X-Gm-Message-State: APuU4Z9tCxVOM+jaHJjTcBgSwzYCq5eEShRk0R6CK/gvI3TvTkxFA1bo
	Zypxa1iYt8afoY6YcbqKwifYC2ue+2n+CbBYmDsHr4j5gbit0g0d32DjnAdacGEkZ5bnuiP0sTm
	IzJSmJOdbf9bvDCeTvL1UdLPAAwmrwnnRBHX+h3JSJA==
X-Gm-Gg: AZFdTZcf2GcDTq7yRknOhffmGoygc6qJgs89A0eJS3lJ5LCrFHDrSS/JzGTmhzsrfOe
	cCGbEbDkDet4RATHkK7Zy+Ud1LV4nUsUPybnB8nwxPqZTkEmVDreYexCSN6FAzYmk52hLmFFxXG
	kO4yGMxFfpz7gNxsT5xMhks2p+oB1iL/s63nhN//tlBX0av1R5aTIHg5N5QOhuToGEauDetnW9x
	GAK1LGoiVs+z0zbOs8nliXTxJE/pkzge9enalOL6oHFo8Z0M86QsO3dyeVV8Qt7gb9Kg4APrwN8
	9wobxwRZ+Kt0LZJzoZdQ5wB2jLAE+3y1EhcynykneoXmJohSrU8e8EvaED4waqxV0bb8u50fNig
	JqML2ShH4L9DiA2TJyGuizKKRd3W+uusz1HxhQjU/aCjauu8igXS+3/gRxWy/eqB2QP1NLFb9z9
	IBwE867IIDNtUH9Rt8Zikp1vAgWZzlllsivl4kFv24x3TTGdMPEAW8DinNnJ5lpU9ho4c3NkG8N
	yJyRe+1
X-Received: by 2002:a05:690e:14c8:b0:679:96b5:ad65 with SMTP id
 956f58d0204a3-67df42c42afmr14205105d50.5.1796141576117; Tue, 01 Dec 2026
 08:12:56 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125170207.1648671-1-simon.mikuda@streamunlimited.com> <6b077609.d7c98a4f.167ca0.0853@mx.google.com>
In-Reply-To: <6b077609.d7c98a4f.167ca0.0853@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 11:12:45 -0500
X-Gm-Features: Aa3M54qv87H9GkhwlOrwailwAzYUP93pclO-lybqVls60K0x314LH2fwQXBk8xk
Message-ID: <CABBYNZKetzCy0Qo8dEx25qxYQzQQwNhLOPfVTO3YqrvkQKqcrg@mail.gmail.com>
Subject: Re: [BlueZ,v2,1/4] doc/org.bluez.MediaTransport: Add Mute property
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Nov 25, 2026 at 6:58=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1222366/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.43 seconds
> GitLint                       PASS      0.82 seconds
> BuildEll                      PASS      20.57 seconds
> BluezMake                     PASS      318.26 seconds
> MakeCheck                     PASS      14.73 seconds
> MakeDistcheck                 PASS      153.34 seconds
> CheckValgrind                 PASS      361.21 seconds
> CheckSmatch                   PASS      322.18 seconds
> bluezmakeextell               PASS      102.36 seconds
> TestFunctional                PASS      1256.17 seconds
> IncrementalBuild              PASS      350.81 seconds
> ScanBuild                     PASS      1213.77 seconds
>
>
>
> https://github.com/bluez/bluez/pull/2924

Copilot flagged the following problems:

https://github.com/bluez/bluez/pull/2924#pullrequestreview-6135059604

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
