Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675294;
	b=xA0ULT+aNyHNPhbgsg8e5cgZWA1WzkCktZbDH3f4GoNfl1xhykMdXevG7elvqo3RjxPf
	 mCDZmXIkrqlW/N2tUlhExtM+Gh7r75HzCxE32ITnGrVJXuWRAb0I53mxqP2eeZ6Pcd2ZM
	 /iRigk7z/yGYkGp8lcfmdlhP+mmicsgltJ4lkKUvgdmITpqzxBiWurdM2FLvHzD3LNGXR
	 lrY+9yjWE4z4vwy7w0N4YM7hNultArHVS+791lIuh/9UPbwUqqEL3rZPxU88docN1kLMI
	 oMQlsUKFZkiElkscN8IZZLvFVspBLv1/yWYLgPi1z8YKgtIHKaNxGPu9TVbUH32Gb0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=C3FSMEMVUOzCuJaxjB0yCHr0wzCyRFhKwjMekAe8JlA=;
	b=VfX0r3W6y9B2fluJ1pWWeBgErGDCHkM4OwDYiVW5mG11TGrd1GwB5PcxQ0qjMLgNx59L
	 RKiHrSQ+1D0EIqWaxQqPufKvlzbIU7tnBmlJwd+1J/LGIKMtkrZfa8mbAHHq2bu/oX6DO
	 yvGMra/rWDjyA1m7dgelel6MfP5QnQnOyHHUYvlTliffknVfbyjvSv4M6IIUCGNnzruZu
	 NdEXxHcuncCThzWjbilMMQ+0IHjxgr4BtiKpnrB0FqszoJw2c+77lVkqsLxK7f4Fy1mKC
	 mjruqhBcqTASdDVfQWUUsH3paA1tVRPhBGX5cKl73Rum8QUtYSk79dIDv16ZcqO4sLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WX8Kb+zj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DDF606A32F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 20:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DDF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WX8Kb+zj
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4ea3c5afaso25936137b3.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 12:28:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675293; cv=none;
        d=google.com; s=arc-20260327;
        b=KidOsfeA/Abq0zc4mqEgDb5lXwP/aEhHvAeLPBvkTPXWPFg9L283Hm3CTiD6NpNqvj
         Y08j+QEorwEzzzRauH087YN9wIYxuxoGH4/DBrFLZOVgnrTFMb+JgN4S2CgA5HHD20/C
         7O8beKmr1p7WhITque+vzvTghq3gIBReKENWLSS1EqfwY4r9BgxRpnIJruaOcGzFlsVu
         Xb+r8emZh3iLqTNTjZq/wnVqOwgFrhyX0lqwg8m7QzPYqPcz7BVh7vX+uOqasYyah/Vp
         PoERlwPSAEabDcVmPFv2qgBdKRnCOpnh7zRR/7/NntDOVsvD03ZDWC0YmL30uap/5IJC
         3ZwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C3FSMEMVUOzCuJaxjB0yCHr0wzCyRFhKwjMekAe8JlA=;
        fh=lzekJrICDAGdY2J/1U7emoK+9ZNTog+KMv/p8qf5lbI=;
        b=F4yIPDZCgUkU+ehun2dOKQ17LFMt4QRRCQpXWPIIaMmOI9Kva5dDLOGbfeSu9stD4V
         PRTE0mb4wsrkoOxIxv64B7wpw7TYhemQgvDoK4Q3A19pvECSf3ijsDVQ3w7gecalxwmi
         vcsyDnWvCbrakstzu67WYdZzO4HzN7tdDmVgjmrenOUVgsEH2Va/YDkTAcaXWQnboxMF
         hWAd1hCdaG8GtNf3iUJG+LFcL+7W2IKc/ahwvvbVTFExrGaENt5htQmgXy626oTTSMJ2
         8wdBET3yfITQxI04lhNnC8pTc4gcB+ipiWsqOJu3P25h6RSABiNjlc9QpwRezmjlgQBe
         M5Nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675293; x=1797280093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3FSMEMVUOzCuJaxjB0yCHr0wzCyRFhKwjMekAe8JlA=;
        b=WX8Kb+zjhua63wGCb7pIOrVBTs9SvCR20c6Ect3om/9i72qEyvkKBILLNo74fujthi
         IvaCq4GWPTfTnlGD/dB0TlT+sWhyK/6O31d7lxu9soLaAiqoQkTGrteZTudP7wJk/+vz
         2rfxURUoF4GzDUgEx0ew+hF/P1wW1abKwdT7qfLVcY+CHiHfj92hZlFv/kkkOag4PX56
         ZWBZQEvcybT0ps23L3WU5AQpiNCxwDh87z4EzLMrMT2HTWVuFGQJU/tNy8giFdL/qa/H
         FEwq3jOdWowcU8vZURJVBowS5mlL9CZ+swOjxwRDUnrybIhtHfJr1g8eeo8d+PNhBNVv
         c7jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675293; x=1797280093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3FSMEMVUOzCuJaxjB0yCHr0wzCyRFhKwjMekAe8JlA=;
        b=QsvcJ6Rz6HU1QZJCR3Oe+m2shC7o+BOQNJm/KsRrFE7a1z5NolaCikArWhB/014UT2
         IVFz7BH0FimYF8hu8hWbkJbocd5fnlLpi9NqrecfkHVCyWhfxUuCpafKw+58ZjDFJ3QU
         RHwT5UUZd3VGaged6qa197NgGj0mPp1adL5YP1Ue1omDY7KyFhMWEkGIlVtJSRJKoXPG
         b87aRRvIUpx7oB7NSgg5vuY9ffWEe9sKkXAp4t7IhgDQ/mYNIg4lt2MEcLaUzJNjWgXw
         yqpj8t7yh2CUuk8o00rPP27wBfSUYKjkGJUkPrfNRrDwfLVAeNoBstwhzzgdiSf2gwX5
         QYlw==
X-Gm-Message-State: AB4q+uHcI4f+OCi//5Vnx/+XVAllrvKFvpkjmG1hMM54LYmfAXIRIbB2
	e9VrxNLZkxmYHn+tHPW6QGogLG3j5eFf+t98zMA+c+/ZBvoQvPWVCWz+d1FdLRq9PK36ScVLzlC
	1QPCQpYLFswwvd49CB3prE3dqRu9DaR+egngoIdWXeg==
X-Gm-Gg: AZFdTZdVhE6opWU6v7lIlqGU24Bxu0wIaeptPYC3TUm6ZIoM0qeVc02EHH70avgQSqq
	lisCRkCj2LUEWiQQMDpYnPcqurErcJGyvKGCrLXWEE18k+g+KBOloWTeFCVyt5Yunq8WcQ7nwqj
	sR4H1Vjec8tatCgyc0mveW06cWI0ijh8zKX9EkH6uFp6B0tw9j4gBKvqHjl0Wt1soKDyjTFtKK5
	Y1RgTCX74iqaNs57nScINxWxjxDg13GuRFDznnzorg6+o8gY1MLNUw+BReR16Hx8RcfyEFObn14
	DJrD5lVi0GqKaNetYZGfx/lrJCvnUDYTLjPwDwPxtN0WIh6Am9MkioCiLwZUIDu2ugtYZiEeNE3
	IALV6GaSsQZKSFHxG0c2K3QrepwYOhguGIXjRW9zJ/JhZvC1mdt9M4SrCdF70kVVN4P0C64H/cU
	vgPANE0GtVUxb649LSfozVtcsy58AMNv8cA7aSf+1GpNfSZdd7LF36Mleq
X-Received: by 2002:a05:690c:338d:b0:8af:4ffb:712f with SMTP id
 00721157ae682-8b660651c90mr46534787b3.37.1796675292877; Mon, 07 Dec 2026
 12:28:12 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn> <6b16e4ae.42d84360.11cd93.626b@mx.google.com>
In-Reply-To: <6b16e4ae.42d84360.11cd93.626b@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:27:54 -0500
X-Gm-Features: Aa3M54rar4jiG4PIxY825wiy9wvQoiOZyefEgkiO3V7CQXZyw-lr1KdnRyLXxpc
Message-ID: <CABBYNZKHtV2cmnQLw=JUZQf9FVt2d3sBQp79J3kcxBja3RP2Ow@mail.gmail.com>
Subject: Re: [v4] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
To: linux-bluetooth@vger.kernel.org
Cc: xiaqinghuan@mail.ustc.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Dec 7, 2026 at 11:58=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1233895/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      0.64 seconds
> VerifyFixes                   PASS      0.12 seconds
> VerifySignedoff               PASS      0.12 seconds
> GitLint                       PASS      0.31 seconds
> SubjectPrefix                 PASS      0.12 seconds
> BuildKernel                   PASS      24.06 seconds
> CheckAllWarning               PASS      27.49 seconds
> CheckSparse                   PASS      29.28 seconds
> BuildKernel32                 PASS      24.98 seconds
> CheckKernelLLVM               PASS      24.77 seconds
> TestRunnerSetup               PASS      567.65 seconds
> TestRunner_l2cap-tester       PASS      15.51 seconds
> TestRunner_iso-tester         PASS      11.60 seconds
> TestRunner_bnep-tester        PASS      2.95 seconds
> TestRunner_mgmt-tester        PASS      85.68 seconds
> TestRunner_rfcomm-tester      PASS      4.20 seconds
> TestRunner_sco-tester         PASS      5.21 seconds
> TestRunner_ioctl-tester       PASS      4.33 seconds
> TestRunner_mesh-tester        PASS      4.20 seconds
> TestRunner_smp-tester         PASS      4.06 seconds
> TestRunner_userchan-tester    PASS      2.97 seconds
> TestRunner_6lowpan-tester     PASS      4.11 seconds
> IncrementalBuild              PASS      23.91 seconds
>
>
>
> https://github.com/bluez/bluetooth-next/pull/1300
>
> ---
> Regards,
> Linux Bluetooth

Sashiko flagged a couple of problems with this one:

https://sashiko.dev/#/patchset/20261207052222.211349-1-xiaqinghuan%40mail.u=
stc.edu.cn

--=20
Luiz Augusto von Dentz
