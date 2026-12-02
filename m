Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229910;
	b=DMH/CszsVD3bC3aMOWQ17qM09o7KI49L9ti9qLpLj+bUw40RsR7nLO7ZKkcE8CtMlKr4
	 bV9Lxizy6Opc1gxTa5v7JTgrv9kXi+L5lq/g8IQMs2XYLQn1ezGHetAgf1ySlodCQJgAf
	 zOcmBqPfq/ysL0GBhYok7DoIsFG19IzFH1AySmDb/YqjIyFCxwJIJKRogLiKWUq9RSDRs
	 Sotj3pK4su7RJc0hC0vWKnoWiK6V4jj+TkNNvUBEmm0qxuqkIHYJqL5TztWNQUK5X7K4g
	 fR4eZlwnt9ZicFRskwKoDr5pTfEcYQCr9SSvd6rhIxyPRwIHKw0fGSpXWq5UmA2IFIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=k1il7u8xtI+GaCA5P8lAAJaQILjjpolYneJuv20XyVg=;
	b=JMrGWK10lSPmXTWPfIeWHdHZpv216nU6j/hrr6uEYq3ZT3r4K0i9q3YXA9n7MFkGBjQ8
	 yai0npGmefaMaUUSjfOCrOnPuXBJuKx1YKp1oHd/GLqQNO6RS+inL95jg/st36GGUKvhF
	 5L5IF1JetexZc0G+9pajuFLXN63i7ahmb1LtUGJvP7QhM5dMNNJJGmi0LXsfwXL1mZ4id
	 MDujsal6R+zAQ9yFky6HgpSi5T/NNsKxhJAwtok5vtKFcTcBn+X20307P+5DGUDv9LLdk
	 CNL0z9Yy7qBm2DL89sa2m3/CT/oNcRpcYqSHFUw/P6N5dXWB8t6yjilaN284xXlO/5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BA7N0ZKg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF40606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 16:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF40606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BA7N0ZKg
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db23d8892so14296596d50.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 08:45:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229909; cv=none;
        d=google.com; s=arc-20260327;
        b=PhbXeGCn/6/xE2Qy7CqxBGoXKYF4xUYm458Ru6XNIqZ/6ruu4mtHro+44x8MHoqb01
         ZzZm/YAdGjv27xT10yBjdh++a9Z7cv9VKJMJ5yXtcGrEKqAxJdzD3AEYwZ+gVrSel8Jb
         Njmy2jAzm9PAy5EvC9qjdI0hZn18YfmxOnwnSXiW35z2ppgrh9ibTzUs7wfCDI26Eh9t
         FzpP3UcDfX5BERU4zrexEtb3KyRuwfJpRzIDMidwUJ8Z9jrp5yO9LAl20/zcy4QB4HwU
         nV5tBjl8XqhcWGdVnqm2W4ZjpMgTcjBNRFAY3rc+E1QZNJMFRZ9/rEOy1w8sJ4g7tR5A
         0saw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k1il7u8xtI+GaCA5P8lAAJaQILjjpolYneJuv20XyVg=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=dTLVAWY26jdvf64o92aLUb16LZB6sLnL12CjMoD2tlhL3+dbd/wavbPshcjjKrZ1IT
         Rmk1axFuWNT/u85uFg9UYE/+LTwRgE+fVkXhyDPaZr8pjVFvLtN18EDTXMvxrcx18oVH
         sAIJszX7qsa1Xnh7uk4BZU4gcDIQPvtTS3mu535RkWhs9+UhDZeYC4TvxzrpijmyAsm7
         5I4yGsNb5O/XMDFuqhGHcyojJFNd+f72s4+6nosRDd0yqUsgGnXsH+mpNVBN18neBWKb
         vP5gQU24dbLfx6R+KcKt59QV+y7sl6Bsob7Kam4jT7PtehnVd1i8ekmiOJeDIUY4Epd5
         MzSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229909; x=1796834709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1il7u8xtI+GaCA5P8lAAJaQILjjpolYneJuv20XyVg=;
        b=BA7N0ZKgm90OFUwudOK3EVeYEKa8uxHyQzVUU2pbv9szx9Bg1xskBZ6lwvn/UoH5tI
         EVqWKMCguSv4lp50CEvJmlL5Ir9EZ3aUDANdd84yhA9DXCxBNAImri1JCP2dBh0X+Ez8
         84/Iuh2cI6mXEnIN8hUpXnDJSheoIyIgBgtZbP4Bk2FBq/MPbpQhh/ilvOGml91bSDPW
         ne71SLxvDzIEV5RfjUvJ9/6igt0/8QNVxSrZBq5aB7FheW9Lqt9iWBTl8dih98E3GY0g
         x29893l1xOri0/MseiAS24QnEEgXyw3UXmUUa5vuZlwaYV0/p10rtCUjHaIV4fvULGdf
         W35Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229909; x=1796834709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1il7u8xtI+GaCA5P8lAAJaQILjjpolYneJuv20XyVg=;
        b=CqaaDdLIKXW7DhXcVE4bciWY/h+m/2tme8pQeHM/shLwVlqnQiVHGBhEcwfSbkY+P6
         iA14T29s1nIltIKBw/3G0eK5RrDLxW9UE1bwzfkejyJiAadWvKxdx1qdQXI33pHfahHE
         kxBiXqsnNgjlBtbCVdgM496owfW8rlUFldzbS8ojqA70kO6pogoCLCEtoTFgftmXQCwq
         ZazRvaqerJbY8Bt3W3ClQTwmOH+wQ8gGZY7Z9dgN8SUKt3tXLGgZp2E/hR+n8kuO0nTd
         FBAxRTbM/kfbVokyv2v4rpJjjJzTnVphhKTUAGs7NHgVnZ6j4SdqccsjSv61vdf9cCM4
         5QbQ==
X-Gm-Message-State: APuU4Z9qeZC5/B+OOXvPEUDRzyJ04EGHfMv7lovKIYalibSuQ4IMLJqX
	Apwsr06QCCk3gr63CGPShQ1B20Ls20ieHimkkkADYhnCEUOTWlkrAP1VqgBKp8yKtFSYsSsmjxd
	3l97dIeP7QtUW6vJCBqNxudpABTNPwCYt2TndWEg=
X-Gm-Gg: AZFdTZciSIx66aElCMowIhq18uCh1wZPZYJtwld37BwDX72epAQTA4pfzsnpphTFK25
	Dw0PMCFFTD3Urt+Jgrtykm0MAiAvdw5GhhMJxAy9xNNFLq7maJt2c+l5jf4547iOoo8DkpNXYSK
	mdzc302sviCQwienBAkMUbNj8oYAq+P7NQY/eh3HBLxQneq9OSsL9y5deosloh7LQ53h4dvT4n1
	hWvi+hagu3iOT+NWtdaxd0/AlvAmAx0KreJ9/XSWhRzU7qJLKPcohTR/3MTuicqSFw+6Vl8XyvM
	l4X/trskIkA5l7xQWHTm+8Cl/tcEoODEWE3zhvdI3UT3iZ5k/sCINCvah6G0yxl9IGDuTOduoIf
	PkFWPq63kZNX7Vzvlw3p3kmVD890Jqm06gKtZVqDiFTyhGyGsxp27xc14Z0B9yQ8LA6wJlhxTC+
	ekE4TDYueXFcefG+0fKhGrDiurGaceTb7NLCA03DUzM3XE6dx9XgJ/xkCp
X-Received: by 2002:a05:690e:4511:20b0:67d:a54b:2611 with SMTP id
 956f58d0204a3-67df4486339mr14559504d50.83.1796229909398; Wed, 02 Dec 2026
 08:45:09 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201195206.3563930-2-simon.mikuda@streamunlimited.com> <6b0fed99.1800fd7e.25977e.8e76@mx.google.com>
In-Reply-To: <6b0fed99.1800fd7e.25977e.8e76@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 2 Dec 2026 11:44:57 -0500
X-Gm-Features: Aa3M54r2A8ZjWc-fPvZd6C_1_tyvrs4F-kcsed6QAB5Cmfe3D_IKCB2zF1epqSQ
Message-ID: <CABBYNZ+FcU8hE9izc9fYjadcv_7S0nOReG_O1Ro6jQHp85LfvA@mail.gmail.com>
Subject: Re: l2test: Several ECFC channels and sends on demand
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Dec 2, 2026 at 5:12=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1228584/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.41 seconds
> GitLint                       PASS      0.96 seconds
> BuildEll                      PASS      16.93 seconds
> BluezMake                     PASS      232.94 seconds
> CheckSmatch                   PASS      239.19 seconds
> bluezmakeextell               PASS      77.83 seconds
> TestFunctional                PASS      1013.45 seconds
> IncrementalBuild              PASS      241.57 seconds
> ScanBuild                     PASS      859.33 seconds
>
>
>
> https://github.com/bluez/bluez/pull/2954

Copilot flagged 2 problems with this version:

https://github.com/bluez/bluez/pull/2954#pullrequestreview-6154758657

Btw, were these options added to pass some PTS test cases? Perhaps we
should add instructions to the qualification documentation.

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
