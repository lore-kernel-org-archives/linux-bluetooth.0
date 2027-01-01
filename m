Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820143;
	b=z1+jCtGn/tdYsjOc4/BIl4dj9yNI3lGIUTSMkHExElM5kDyT11cGu4FIlmgJCSWGU+FJ
	 jaCCabOzmTKXRHioKo8WjYBxjGAXjrnliGPnykT4IU9m75RLzBckdhrpSBOBh5HTohMQl
	 La1FbCM1aazYzYEgipRedJeOrRd5STFwdENN70RduT/vQt+9+XKmVwt7CvA0GYr72Imtc
	 j61fq0WjDXCFf5gc3n8ldfDsSUAYIWn6VerLz7ZbF7AB7wJU6qQJBKRwi57RbHmLSFm3h
	 YqTgxGIvl+mIeJ/fGskHSOUCaHwdfxN2VPB41TUVBZ09ZHJQRCXQMIuIf2ThVYd/kDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8pCLzs99U4GeGzbOZEQIEk721TbLAhp+BSy7+SvnHWs=;
	b=BBn0Vrjyk3jkqMEaynjMHIMTI8ckAA+EdL2Ex1W8G0OxzGWe4DzAdN/O5oEfhbKFpApi
	 XAp/uBf8+k/CJLYEy7g8x3kbE0LFZgS+m42FZRx8FcF2t6I4Ac+gf3J5XJLFCQumpyl9A
	 raGHCvtwO3VmjdUopnVmwwW7P+2rkLRSYjL5BHUEzI3YwI3iG18ReO5MjNhUOIfLX0NYH
	 /KYkCbXbk3kw4S1gA4TsHtqg+wm9xEr8LQlrqWFS7T2O0FZ/gsA+xDeqmw6XIZ6tk6OCy
	 86YMaBBCto2nCzcPoxPx5Rig4PSu1XQwgd4ZngkoozjozuSP9FMGLkYREQkpsikCDig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLCtcuvL;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FE1606A684
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 16:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FE1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLCtcuvL
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-560a9616537so71080101cf.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 08:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820142; x=1799424942; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8pCLzs99U4GeGzbOZEQIEk721TbLAhp+BSy7+SvnHWs=;
        b=sLCtcuvL3JS/qHxY+siVBTmTyB6M1Ues21Bzoa8PFs8kLI8vIFFqhMo6Ox31UlkZB0
         VqpRXlP28mdQKNSeJndIAvJpB0vCHmjbYgwmRYn43w4z2KVV7uXTW5Lt0dyDegJVSoJs
         dSL9jsIv2LGC6FuaCqtvAaI1w2iiWXHpr8g4YEyDKRfH3mY8AtwmgudznB9hhZWX9lys
         5q1BXUeb92Hw4QXs+470Uts/9RyGUIwzAAzQ3wRkZe+R6C/05FH/jur0UWyJQ+ld5XSD
         SYe3/EbdWVIoUQMaB7jnkLVzwT5l4ynVMkGd4jNTPMnnzeC+9DB5sVEsqgd6isMRTL23
         2Xpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820142; x=1799424942;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8pCLzs99U4GeGzbOZEQIEk721TbLAhp+BSy7+SvnHWs=;
        b=n9nMah7Q53iPCzI1fH6odEj9iTPbsH8BVB0LT+ZYlFpz1aQE2YJXTaoeU605GcRl9n
         DIkwm74xQMw7UgsvWIq1QX+JB9hxNQdTI3o0ubwvERL+KOJf3hW73X/51Wk1dHe9wPc7
         WpOkdU5wa5EJh7YP8cXfXJy1GZ63u0l/8qrF20gFLz0sin7IrSN9FAvq++TUlj/Qfs77
         LvUv9iZ5Y1s7xJZaVnTFO7gQpctkX6rOmH9YHUOnLi4zeN8EpawgaQnbY9yRTLn6RGa1
         0yBNTENVX5n9F+8zFoyT2i1KQo2u8H9ddLWdnppIT0xliSVQ18Pq005nG5aWNXUQg0sn
         8Oxg==
X-Gm-Message-State: AB4q+uH5yfLOJ7haIHH6ZaFhv2xPq7zHC/e3KrsQaBp2dfnIhtJBM60h
	8CZS5FvS3c8PsF/priKfOFk20GSPKjNMT0K6cezXMyJGz+MUM458alXnaxtT3A==
X-Gm-Gg: AZFdTZdzH42Aw+/VlLZWlZoTYCLL1LOktrARujPdI4YyCXfUeMFM8ndBLDJh0MIKvS+
	6cs6jsv8J20oCEAZL9hBfEvO4GMy2RYDArzepDIlRdPb67UWRVmeW9mjVW+vT0GeuVVQTm0eNDj
	2a+cbnoKAreQnlVx7QzwyLbwqt6XfMME4C1tHBB+6pvQWnHKKtGHbtD6gp/HLwsRch9xd0y7Oh9
	8CAIalrKqWHW15KrfzEkB+LxXtLAC5M7reNH6Ee4DJyX92l9wW+lFelqLJ1/X0yS1BPXjxWprYK
	FWGQFwnDKw+ybsvjQrHfwk5hH9AR4Fx9SQhVNmCI8pCNxTNuEBnrdMcINYhe8O6EpS11vRz25X1
	7oxByQF3Z1Tk4ntippGREifMyiTKtHaXqy1tF4ePJdc7T2JL9KlyyyhSVhfNmkSNTGGg4MNixJD
	L/slRkdRuTqglzSkac09sbUws0x/SkkcJ7ZUATsiDkMuTlJawXfWGoIROW5i9LbxXf3KVopvAUF
	4cLS85ZKo4HllAsbSYw0Qr2YdRVFi/MzLG22ga/zKdrffHzT9i6GInkzQfKoAkPEysiqrV++QBi
	3Qyi5Y9q
X-Received: by 2002:ac8:5dca:0:b0:560:7902:8ef6 with SMTP id d75a77b69052e-5608f499e2dmr548988051cf.63.1798820141973;
        Fri, 01 Jan 2027 08:15:41 -0800 (PST)
Received: from [172.17.0.2] ([20.97.191.106])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm321801861cf.19.2027.01.01.08.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:15:41 -0800 (PST)
Message-ID: <6b37d12d.0889662c.176525.1337@mx.google.com>
Date: Fri, 01 Jan 2027 08:15:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6471950917505058192=="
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
To: linux-bluetooth@vger.kernel.org, arsenova@a7snv.com
Subject: RE: Bluetooth: hci_nokia: Limit the wait for the UART to drain
In-Reply-To: <20270101110226.3329362-1-arsenova@a7snv.com>
References: <20270101110226.3329362-1-arsenova@a7snv.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6471950917505058192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258321/

---Test result---

Test Summary:
CheckPatch                    PASS      0.69 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      23.52 seconds
CheckAllWarning               PASS      26.99 seconds
CheckSparse                   WARNING   29.23 seconds
BuildKernel32                 PASS      23.60 seconds
CheckKernelLLVM               PASS      25.81 seconds
TestRunnerSetup               PASS      553.03 seconds
IncrementalBuild              PASS      22.55 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
drivers/bluetooth/hci_nokia.c:282:23: warning: incorrect type in assignment (different base types)drivers/bluetooth/hci_nokia.c:282:23:    expected unsigned short [usertype] bauddrivers/bluetooth/hci_nokia.c:282:23:    got restricted __le16 [usertype]drivers/bluetooth/hci_nokia.c:285:26: warning: incorrect type in assignment (different base types)drivers/bluetooth/hci_nokia.c:285:26:    expected unsigned short [usertype] sys_clkdrivers/bluetooth/hci_nokia.c:285:26:    got restricted __le16 [usertype]


https://github.com/bluez/bluetooth-next/pull/1490

---
Regards,
Linux Bluetooth


--===============6471950917505058192==--
