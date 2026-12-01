Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140855;
	b=evVTZpG7xcnnWhYYSkg+JteiQ7Y0dKioSPcauy6tiV9U1cHqyvKViL5zvsZoEdxsXVSS
	 Vu3HcVfbt4O9H9bD4nBnT2bRbOfrTd9NEWw9DQ9LJc5PQALo44/6JvEfsghSArZxcmuZU
	 /KH/zJnhb0cglnOQj0Spw6SjuECQR3jjMOHVvWmXprNZEdn1LuIdIzC2ASFtEPOqCOzf5
	 kUWBso0Gqqli+na5fVxDzvFYZ2+A0FciwDCfg4ZC8vzVEpT/VMvGGDZnqlyU2XRcWSFRV
	 6/yoS6tUmTcTH4b6TkDOpxgEMsvI6PRIIXV3y9Gtpyb/5+238eD55Rx6z1xufrhB4dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=M/VxOqATirmv3+QHyVtGOyMrr1Vl4G3ncveREpwfS8Q=;
	b=nM97zIi5eEah49W9uNgwxuUBVdvtVADJMGk7nr5OmH11qU5KRoJ0xU1AkQfe8ggHDnHw
	 kTqeAzb6g2+WxK/J90PFKR+crLcDm4h3X8y7y55hzalPB/CLlNW2oTV46D5d3YePzUok5
	 V2vsTDgH38BSv1juB+fsENzhVR+hpRD0qLykVW/84RZ7S8jQu+rrWeZXKnCg2HjHyzD8L
	 viOlaYfZG7TK3pnD6AwvFwb8cs0pysSdoD7EeoegAuIHUXTyoOMiHtP3/PaUzHhyo2RTY
	 cnaXFN8Ego/5je0L2gfEXwRynMwkTCEDS1cnaMhDv+0yYABJwduA4rvZe67FSX6GsFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qev0eDba;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8494D606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 16:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8494D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qev0eDba
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db5e13b0cso11105128d50.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 08:00:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140854; cv=none;
        d=google.com; s=arc-20260327;
        b=UkEqW/KqNrT9tNPpzoUesRYBDrFAPqYvaIQqRqv56s184QnYPkp/HqnQ70nP4WOt+Z
         2emgs8MYwfMDvTR5NKNIb22LM2ejMZ/4WXYAxmIXyTE/CHXjSKfJneuhOvBwsOqfBBW5
         Wj4onIuJj3a4l797s5GsTvoG0VDwEEv4ni9m3nSwJKNq04moEqN6BKXVgrdLnODogZZ9
         SDS9e5BxooPQ3/PorXkCGwzKz6z/V0h0+CJ+3Bcz8VCj1ONLSd8cFXKS+Jf4ugqLZjKd
         qOqtJutDbbMEvqDP9K4QygNnlPv+HB7TkpPro+hC7wlpAuvknsYxmIIAF0huaThMbuXb
         aJYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M/VxOqATirmv3+QHyVtGOyMrr1Vl4G3ncveREpwfS8Q=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=GWC6QTht6hHgiF9ksZF+7lcP4ihnLBiN1fmagxgmbe/zpJ2iSrioYeZo25wezQW67G
         nV5514jKcPh9whn2gVh/zDVn7CIAoWuxdI3Fssz8e0pMPghmGEgvL4B1Jn1iaDK+5RL7
         VOv1X7PdagL1CHPrQJ0o4pQw3QAjI9hSY8pe4WZMlDDWqtfT3DbkPE2o462vSTIBXeXO
         Pv0GmsDFxzk245bVW6WMgp7bLq61QlFSQCvJ139I0/bWj3klZXznc1dNjChC3kLYITEt
         Kn+YH8tGzqv8WBmw6uk/Exm31qQk0XcfDgbFSfla0Zs0pCW87bKw5upc9y6/c70Kxguk
         OkOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140854; x=1796745654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/VxOqATirmv3+QHyVtGOyMrr1Vl4G3ncveREpwfS8Q=;
        b=Qev0eDbaibK2NKoqdY4wfM55rkLdE7tA2oXuvqky1HcHZGVLSm6/pAbxCzekS54iwd
         OXudn8HvAZdDQSJX5xycBcYXBQqTvrGaXktmyvLoAH4vd5/oUWKu6sfDLI+/4PpheXgF
         7B4wsUO3RakROvdm60Yu/Wfnrv2P4Js8ghtysrRuFQi3BwbRXLe9pEKKqGisQDDpH0i6
         PbXsGy2Db4D3cO+glVYhF9z5LZFApmUWr2tlZ3CTPcfNhxEQ2VJgRUUQso0YqQbWteYj
         X/sbtXLGnNEQ7pTlz3UHLHMbWmjuBfUwjZycrN99gnrnAG19oSVm9doJRz9426TX+erI
         IBDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140854; x=1796745654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/VxOqATirmv3+QHyVtGOyMrr1Vl4G3ncveREpwfS8Q=;
        b=cVdHyxkaf6NjYCvklizTzg4/PO0wTYNwCl83XpXW62U2eTMDrOLr1ExIOyIhjiNsck
         PLaRnkvMdpwJicrd9lAU9C0TbIqsFWgkh3dWlEKNlOuOgzBlrwTkPWQ3CShfkErfs98S
         2oHxwt5V+G+fICotPRj6uYXVKM8nhNVtWdx7J74c/6LUFooxzcGfPRp9/pNbMc7nGC4H
         9+sSzG54d2my9l/Y+rM6eqGR5dqc48vE9bWa8RCuGDe4BGWX0YC6hgAOH652cSVKdkAA
         1Mug9vcK0QOwgt2/bbsTcwNjo1wxmruNVttZ8Rw2nuAS3YQcVsw5oIWKlHw+snHDziYz
         4JWg==
X-Gm-Message-State: APuU4Z+IByE4fukE5uE/EGb+e3zsI5QMtH2GVfTTrnOxxMNgJ9E5SHzv
	CojNGEgQT/KUz1aNYGuXTD2Pnr+C7zO+LmZ/EaRxelrjOVQ4CY9yvhnHTPmJ5/OBdW/xFsUA75Q
	FSH52D6oHND3r/WijTQdF0NtxXvT/WZh+7x3EplEcsQ==
X-Gm-Gg: AZFdTZfXo1Px+hs8cZjIPsg/8yGPx65j3AHKhMLvnelSJHj662aQCb36jMjn5FBusOV
	vTTIQ1q0Y1xC+8tBbnfjWxvh96SDcPJ6Q2tztvKOuHxbpbvl7tfLl338P+Ssa3BevB/4QKN5AtQ
	x+X1VrfyrviqJzM6u2+124AcV0vmk6atsrf+QNrvDmc/SOHL1B4mGBw/tgiV/9midSTZiUUhb/a
	Bmq+WAJN1huRrdRuw1ARYak8Yfud3nJJSXxZtJpW6gmK8gyOtrO+FXAwUTglmrILGjdnAD9on55
	1HXNt3Fy7Unco+e3DHYTsWybPGnIfeaotiSI+wgOiIhN3MsgxyAUwcV66XvGJb4GajFawkuw7ss
	je+QPv2E7d4KFK2YPVmneJogxmraS4nQllVoF4L6xD+g2i0lqSnNse+FqqajqsuMpUXYeMhSEup
	AKMXnj43jYC+fq8vcfYGJnZO+tol7Kr45Xr99igO//oVt0BQct3AeEGAbr62enKoU1ghY0hC7F7
	6gliEN7
X-Received: by 2002:a05:690e:128b:b0:67c:1fba:b458 with SMTP id
 956f58d0204a3-67e30be81c3mr11076962d50.65.1796140851029; Tue, 01 Dec 2026
 08:00:51 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125165906.1645581-2-simon.mikuda@streamunlimited.com> <6b076fe5.7439f5ce.1c54ec.1eba@mx.google.com>
In-Reply-To: <6b076fe5.7439f5ce.1c54ec.1eba@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 11:00:39 -0500
X-Gm-Features: Aa3M54rL515HeadgyeJgVrCbDbnXJfZ09j2WmZlTwT7yXPnXAaREa_nFL0cEmQQ
Message-ID: <CABBYNZLbHFcy892X56LDbV3XrFzYXrMqB2KdNSZLDztAB+b0mQ@mail.gmail.com>
Subject: Re: Fix GATT over BR/EDR
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Nov 25, 2026 at 6:32=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1222363/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      2.95 seconds
> GitLint                       PASS      2.10 seconds
> BuildEll                      PASS      16.01 seconds
> BluezMake                     PASS      189.96 seconds
> MakeCheck                     PASS      3.10 seconds
> MakeDistcheck                 PASS      113.32 seconds
> CheckValgrind                 PASS      109.76 seconds
> CheckSmatch                   PASS      197.97 seconds
> bluezmakeextell               PASS      69.38 seconds
> TestFunctional                PASS      940.80 seconds
> IncrementalBuild              PASS      239.77 seconds
> ScanBuild                     PASS      691.63 seconds
>
>
>
> https://github.com/bluez/bluez/pull/2923

Copilot flagged a couple of problems:

https://github.com/bluez/bluez/pull/2923#pullrequestreview-6120968981

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
