Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488791;
	b=EBlOakYY8PaAjoufKbasXJz7Y8g5aZfeAFbLzI5BabdAeBa3m3KawVoihUhsX+gdcibx
	 yYKe+SKGqTW7b6kTfbADXy03hpbAttLBWbjb3SSueC/gNkPahBuuLYeyzpQbvkMYXKM6r
	 qYon8WcZ3BLIPI83SSKrUA5F0JXiu/MebrYPU0iQSHyIkYnphZEBy+HCiXNRSqwc3I3v3
	 c4A65LN54OP70urGD2wRAJttnmIFsd2iOZZ3k5Kzff5tMx5GF2bNolggLPibRAxXTp/98
	 iF4Pvqs2iiWYRvOKdu/BblKh+h3JZuL6fNKhX7o4R1iQagU9fWDKEXhh5Ay68w/Z5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MvqQIraYYDbDYGJjzk2N4g37T782jD2lSRnDpQSZo+A=;
	b=5l0p0mmdiU6l8NFbnVLtypk525tHlt1gLVZfUWSi758OujEdn0Kmr6v1LPTVbieJtwGP
	 3mq+Kd/D4M7CR5ZUFU5FJSNPn/OoQOoIoJmPHEpdfXRObYHcLUZHgKq7lzAuuAy74yAim
	 Hl0b68a3LY0KwFez4dwc++YEyMDWJvuVfOLNV23KjvNnrzsFL5bqfJqp2m2MGaITinp4F
	 L1wdl1Wr7ShAJj8j/a9j721HUDcEq5b98aHySwyiFKXoIo7o9AK+WGgAQSl8+8F7j7Wfa
	 MtXcogXFi+Jh7DosiLmm6f4bUtkAfx24izil+JP5PU8AgMcu7fpnTgiS73Qsqrv2m3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rnu5G8Xj;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F609606A335
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F609606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rnu5G8Xj
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so1971009eaf.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798488790; x=1799093590; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MvqQIraYYDbDYGJjzk2N4g37T782jD2lSRnDpQSZo+A=;
        b=Rnu5G8Xjs1l7heqDbcTtZfBhpQQA1b+WF0RU8i4sSebBfL83QUQEsya/hd4W54RLxA
         h14xdfDcy0mR26Cbxd0UbhQwd1kRW9Wrj/4H1MxEuPf79TNeIZBBVWIzvP11BrsQrk9y
         EMhwZGYBYtsAEIG9a5GusLjaYLp4EuzxaOCM7tpH+Wvtovm+tYnH1CnWOO735NvjnDak
         r7SsBmOcTYAULxJb7yu0u+0rDb1D472OV1471v29fUC8l9XNoPdvaLZ4N9FRKPZDeerH
         R/1MMGH7+f9aSmkueC8Q0yDjrMseD9ZBpqxW0EowxSJGTPweyWjtY6+qbAH7+cU5vbt9
         Phbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798488790; x=1799093590;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MvqQIraYYDbDYGJjzk2N4g37T782jD2lSRnDpQSZo+A=;
        b=DUBjZSa9iDxvVhQfXNDgog6IZBUHG9F2sIxKBMsJBpK3jkAURQiUjp8dZnEM8fZU7/
         Dpli69BoxUY6hT2bwZidCqL40g57TShQEavOgX6+I93LE/Vnin/XjCE62BrijeNeHfUJ
         9NQgY0A0d376wOxBYET/1LCudkVip9fWe6UDPyTkLeatdp8EEiTXpRFG7OA+6LXCRKzt
         TVjpqMfOiE7WQzTiUMkO0zFIFZgASGBVUP9cZ7e9kxDlCvdEkSK1AQz+S+mcHr34Adcz
         5A/rUX13u+13bzYKMxTMLyKt7JVit8zWWbjbZnFV63sQQxj8TEx3w5/ro1ddrBm7DNTA
         Vd9Q==
X-Gm-Message-State: AB4q+uE25S31NEZ1oqfrasGCPTHRKHWdnq6W0VLwdXf3rb2Al6AQB9/+
	Lvw2C4JnoCgNmGx3lndWttVjjcVlO26P+BJf3GXdU4dvVv8h271Bjh3HRyVkWA==
X-Gm-Gg: AZFdTZetF2h9QmATExW5jt8pnHhPi1JaLx0jj/ksprgzZaoHWVLwTnTgjcdY28xtXsb
	Y30q47XoEYPulsiyo93+Z5vsoaWspN+tZO5JUwsPAS85BoGeM8dVyWS35Hsxu0B9heXHGZL1bGT
	9dGedPOCH6jaKfSH22ybPnCH82AMTWtemrscRRXCajJivIsx9T0MFdp9u4es7QsN5dz0YlHnutN
	OtWU/fT1/S/bnfeBUn6XopZ4Ovr5zYtJdzSUm2jNX5Mf+cgAwRY18x/I38X1rWK7Y1gd6vspkQ5
	6ad9wAG+mhl4epVJBz9rEcVVPYPCrM0+IH92FVgcPzXFEpLi1pxAdcfJzNkJYzaltfVY8mP5B2r
	ca1IYpYadjY2D1GuUr2ewhxlHtMWSZf5db99mgvZs/DIJWINo5MgV2v7DkR2Z1rG5cJxhGUzkIX
	CJFX1jwsGmjsWR+DN06U4rS//C+Zw+uBmG3r4F2pDH2AtwcCtQXRCREseBBH/WoWEaOlTwk+/ac
	DRX4GL9kRjrfln+TXJHK2oHVTNulCYUPXWenc4cHhPkBcdeu4ZoFK/RZIY6Oh/qxm0JhUCYaM15
	1xkf3jQOZQ==
X-Received: by 2002:a05:6820:7084:10b0:72b:f883:a079 with SMTP id 006d021491bc7-73ac6f29e6dmr9989477eaf.63.1798488790209;
        Mon, 28 Dec 2026 12:13:10 -0800 (PST)
Received: from [172.17.0.2] ([40.124.227.110])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm28865260a34.17.2026.12.28.12.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:13:09 -0800 (PST)
Message-ID: <6b32c2d5.85e15926.33ee9.30b5@mx.google.com>
Date: Mon, 28 Dec 2026 12:13:09 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1987826169098004076=="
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
To: linux-bluetooth@vger.kernel.org, killallthehumans@gmail.com
Subject: RE: Bluetooth: hci_core: Fix false LE tx timeout with shared buffers
In-Reply-To: <20261228182954.1452647-1-killallthehumans@gmail.com>
References: <20261228182954.1452647-1-killallthehumans@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1987826169098004076==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255604/

---Test result---

Test Summary:
CheckPatch                    PASS      0.54 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      19.17 seconds
CheckAllWarning               PASS      22.23 seconds
CheckSparse                   PASS      23.62 seconds
BuildKernel32                 PASS      19.59 seconds
CheckKernelLLVM               PASS      21.03 seconds
TestRunnerSetup               PASS      473.46 seconds
TestRunner_l2cap-tester       PASS      15.39 seconds
TestRunner_iso-tester         PASS      10.97 seconds
TestRunner_bnep-tester        PASS      2.82 seconds
TestRunner_mgmt-tester        PASS      82.51 seconds
TestRunner_rfcomm-tester      PASS      4.02 seconds
TestRunner_sco-tester         PASS      4.91 seconds
TestRunner_ioctl-tester       PASS      4.07 seconds
TestRunner_mesh-tester        PASS      3.99 seconds
TestRunner_smp-tester         PASS      3.97 seconds
TestRunner_userchan-tester    PASS      2.86 seconds
TestRunner_6lowpan-tester     PASS      3.96 seconds
IncrementalBuild              PASS      17.42 seconds



https://github.com/bluez/bluetooth-next/pull/1467

---
Regards,
Linux Bluetooth


--===============1987826169098004076==--
