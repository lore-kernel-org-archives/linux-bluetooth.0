Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662600;
	b=3R2EsPQaqVTZ0JFhYDiurPsMriw8GYK674ydkOYeLIF+TDJf3yz8h6NUojmksf0VZICy
	 8PrCuNMD9wy+nk83M06gZp8fnkDiODQcBtMhCyNz824Xm5R8+pVmm+FWg/yF/Y4JpgOJV
	 Tulw7GRIcT3SkRFMYorBRWyOoys0ptukb1fJlGcjqwu2dlTkEiu/lKrWmijb86jndPU1C
	 5hjv+9fWPt90xduvf/6hULnN0IxV7bCtpSwyrQ16oeRsVcGaNONA4TMTNJGNH20iEt56n
	 m1OIw3D81bhhzQv8lYq0GU/7FNIm9aSQmz9cVndoDcPA7Z2Q8HfU/QZ/iHKyZZyeO4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+i/Z1eWb7FO+sTLoGe6bL1b5OzzvZrPzb7myWRv6kO4=;
	b=aafi/qrBZPlSMaXk5iu+JSG+9HGFgo2qETDtaqjZspC8L7f9d6yU2LONF+UGUdQixP2z
	 u6sYijlIt8H3wPlkfJ2RANTYzGTPZC+Yvb3xNslTee/YTexxDGLldM2Odp99G8UE88Rg+
	 GWC0j9yHdgAEDTP0kJKrfFF10FDrAvNGDP/oLkC/DfwXBzzXGobPq5t5YKFKdhJgnKtga
	 EECvWkvex+BY+aUFO9cL9WEZ2MPzKcY0V+mVe6GJLeyRHdOZ+Vka0hEWbSMACW6Zajlzw
	 vJfP26iRKNCJwNR+0wfW8u8GIvN/C9VZ+L8LPEtaNZZQENm6H5uuQQa2uUQc74K9xIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYn7op7D;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E05B606A33F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E05B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYn7op7D
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55ade1de0b4so37135451cf.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 08:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662599; x=1797267399; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+i/Z1eWb7FO+sTLoGe6bL1b5OzzvZrPzb7myWRv6kO4=;
        b=bYn7op7DTkASvvWBkzJE0KtsUIp6IDx4V/UVCD6cfytaiojtKxeTC5pXcAGTSCyJjg
         7+LFYCBxfxmtpyTJMiamyDZupefMtsgb287X8Sfwdp6Q4sdMDfgpqz2uVJzFY8mQWI2D
         p7wmxQjs5rR1GoXDCl/vs7DyF5UE6IaoImGjKI9iHdSy3kWxPDK0Z+HUVZN/mNcSZgav
         2HrZyFwaNUpN5Ud7v9XKr1fEtdPO+sexcj6uRe8diZ/MpXQAyBqK8yrMRf/FT/RafyV1
         ZeDljpFDlHZaWAfaupRGtnpCfZgRNqm29MwUhQBrcuilj0zk8B9UUAaofn92BxLXDQvP
         tZfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662599; x=1797267399;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+i/Z1eWb7FO+sTLoGe6bL1b5OzzvZrPzb7myWRv6kO4=;
        b=oryFgC7bhgip0mv2HQh5/afaHrQNHze6OlMsQ1RWaL8j4k780tLgPjAm2gZjulllqM
         C/PUXLh0AahI1FmovvUiulZKUFMLV9F5KAXfosh4P1MgQlRCkSMKa1q2GlYkn3fQvDko
         suPzQgfgmkmKeJYjbBCKHWkDZ/Yccwu/kcQRfGrTw+IyXAVcKr+c6MjAhy1fOQxtf7AF
         n8ec1wUBFbkY/OG+kLTk+45ZLI9b3EVQ1vbW28iuIEOWArZdQNSkyavyDXm3SUVdPKhd
         ceG3Xo9kyrB4gW3Dv6g+cx4AguHHWgKfWDTzFSsqiEAvsmTgd8ieV1vAhOFpwqQi849d
         a+xg==
X-Gm-Message-State: APuU4Z81nNbeQmvOGWaQ7lkGMcr0dsPccPnbptlFXZq7vOGMNmn75tNT
	skFYOHRx67f7iAbhbCpJr5V0HkrqXQZE0LnqLEbt1hgmPevEE5PorMCrt5pzu/ka
X-Gm-Gg: AZFdTZdWdnJhalbNfFknceBhr1pvCbWIbYC8LM+y3ITBPX71PFYlHtZ2LfWdP5WSYfL
	kkecXzyLi5SeY3lYdinGSgJGal9KwM9RVQbsSshW8Bz48ZyWTP53waT8Xz0eUnFc2LyQvbjA9IG
	41XfAZSuCCPmLNccGnTkNHgjRYcorHGQ1C33DDUYOHSGEDahDcMNhrITfZ+gBdECJi/HaTtLt5m
	AaLeddL3yh9tXf2Lns3GaGjaoF0HuSP4nux8/i2jxyzcR753hisEZd8G0FVmcV8+94qS2uOhONT
	yw/fox50M8Jab2vmZ0zJCDItyGT1kxrqrxIDHRtncaq97qutPcE3cHmSAU8De/S2SbJfjAUUamo
	VL2UQrcFwRhdfEAW0cQbAKLf16ubX8v12lo/JuRWUvYzcaOCuFJLGEHbcPn2eTkC3mvlERKVEYh
	9EtPzOqfZE1KwrmZqqlLMMHvjfdXzte2m21F73QRVStgW/2X4ooZrUGHxjZFHQjjv1y3L5+wjb6
	Te0hj49blGDsr8z9Vg1rzl0FcWnRgj01FiSu9JfWEpg1GhJ2dzIW09a8gT5fA==
X-Received: by 2002:ac8:5f0f:0:b0:535:23ee:eb7f with SMTP id d75a77b69052e-55e385983b3mr208942801cf.1.1796662599323;
        Mon, 07 Dec 2026 08:56:39 -0800 (PST)
Received: from [172.17.0.2] ([20.109.94.48])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36626c03sm96178121cf.8.2026.12.07.08.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:38 -0800 (PST)
Message-ID: <6b16e546.ac6a3bbc.6e557.9432@mx.google.com>
Date: Mon, 07 Dec 2026 08:56:38 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8142821810923106198=="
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
To: linux-bluetooth@vger.kernel.org, ahmetbilalyazicioglu@gmail.com
Subject: RE: Bluetooth: btusb: use dev_kfree_skb_any() for deferred TX URBs
In-Reply-To: <20261207084757.80347-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207084757.80347-1-ahmetbilalyazicioglu@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8142821810923106198==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1234072/

---Test result---

Test Summary:
CheckPatch                    PASS      0.77 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.33 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      31.28 seconds
CheckAllWarning               PASS      35.02 seconds
CheckSparse                   PASS      37.43 seconds
BuildKernel32                 PASS      31.11 seconds
CheckKernelLLVM               PASS      34.30 seconds
TestRunnerSetup               PASS      744.06 seconds
IncrementalBuild              PASS      29.50 seconds



https://github.com/bluez/bluetooth-next/pull/1303

---
Regards,
Linux Bluetooth


--===============8142821810923106198==--
