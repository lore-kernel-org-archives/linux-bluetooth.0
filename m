Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422816;
	b=30JmHA5YdVTt62oRZi8QrMe5DsKsBqQGQlpVlGSLKxTvw7n9cZATZZx1/cYPWg0ncjMP
	 FvB2MFEckdhdKRsDUnt3MU5NQcD2s9PMoEtsjCoLXeBIVndPnnY8bauVwx6Iq3s8U58Ac
	 KsGh6ZPEVWwlkeuDAwpJ7PVMZhDiFp55hpkvS4+PY2Loyqn8T4ceAHcOhIt0zkWjkosuK
	 t5/JAYVlcQReTcCNGGBc9THMlV0Tx+5ucZx6Udap8iXg9+e/lSq7aIRfmN5qlecs0oqRE
	 yjSGS37naukjyxJh4mVAAvwfmZTjw9h+tHZnSSOcdZgTa52KZQB1IBcf95STIrAcscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tJESAweKsRUaXDWlEMAAwcVOSnUJs5jIz1xR/7TioNY=;
	b=EqxSgfp4INM+zHLK+LOsXUkDl9JplA8pYIIdhBYmlWZjISGqVhVIwUK5H4E4UgDlsZrx
	 HijYcRYVbEY2hbSpZed4QtICh3C3dIh5JjDEOXQcC2QFKZ4U8eSgSqdd6KgKriurHG8+9
	 kqhbQYyPJe26t1eMMqzA05U8XIclQsocmj3wI6APcsxC5qwjqKmeEk3ioQkGWOk7Ei/e5
	 0drMRSIInSEz+fvB3p0xhzXJZw8QL1KWDc+XcVDia314+amABu0X/FuyXpNMnCXhI+A2v
	 GXfxYLJvBw+WX0bj8QTfYz3hRc6YSP2cZogvWQ9/caVUB2jCZXpwaizwOEuKIyKoTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idu4K23O;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177A8606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 22:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idu4K23O
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0458cc9easo15351675ad.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 14:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796422815; x=1797027615; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tJESAweKsRUaXDWlEMAAwcVOSnUJs5jIz1xR/7TioNY=;
        b=Idu4K23OLQoRox5eR7EVgUpBfOR/9nudqJztCFPSKedZF9W8x83B9CeHrLsJLw06Et
         OBDJcCDo367lLPuHSeFxmPHdwaEbs4eIQm8zsNG5KgLoTTVzo3VItWlenPO6NmsUiLQ7
         RHxbYQHxMh59q4DIadx467x9z2bwEwOTHEDUdWXf9ebjSFR92BhEXc2R9YPWjfz6GfmY
         j3FvQh501a6EiyfpvQrCUcKz3APv74QzmdbNU+nWKJjoAhKCxFrcHzqfIOTEhDwZVH+H
         lb7a5Q32V7oyTJFFjHgfZo4L5HdzVD/jRB6OrC5brgpBwBUEuCA8xpEtRRqcF8A7AlWT
         9V7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422815; x=1797027615;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tJESAweKsRUaXDWlEMAAwcVOSnUJs5jIz1xR/7TioNY=;
        b=nmON91GQBwqvd8MQPSDw60DH/DEgkQENayooWfKtduM2tBFervDb5w0+cMKG+jEv2r
         Jr7CujcvOgQoT6tUC1yxW6ZW/LMaaEkiZ7wUDkrCMUk82TAACCUAqE7kF4+utzLFz8fN
         WO9cMekO+/rx0OEBKGK12E214xP3sDW0FF+jxQs6bkKhaLqhnGjRWdgWqr3VKPfRsoCE
         vHwOpAf7uIV1FzRK+eKywga94dr5L04119wGxm9xJBwuFqIMp5H0b95Yh6v+R5aroe4A
         LCERMMi3Y5DvUB63OOwO/g9lEPYa1qLo2NMUZLZ2ELnKFqY+v9Hs1DxYYf90r+G+brs0
         2ATw==
X-Gm-Message-State: AB4q+uHl6BuaeLoVxhhN5//ySwKHgmKWZ0OsABvesFs1ralTRjOf3s6R
	Y0QTWyjIhXgESrkpyMIBNxojJji4VVnoBqbsPsX3xdUUAy9VHl/RkX2qyUKUmg==
X-Gm-Gg: AZFdTZds97FVMkv6Bl0BKPUeOShnwwhLPtVavFaLpTLT+tagKDCwge6a0Fjtd78QFkf
	gV7MSzY4YI0WjwC0eEnyC6KlM7Wp+3BnNlR8+krNiH+9LI8NeUL4a1iDMaTVfM5RSxWL9yH0jIs
	BeW/Zo36evIcdAlYlBKoVi3k8D30UEm2uWAnDkqdbEoDeZWcdOIjGJhQ6FucKjKW62gqDQOE09F
	oJ7mBArmNAVCmQ4AFBZw1nHTSSOpWFkdrnKMrvhVrIEtruGS/TyNU3pD4D8GcQacyMxYPptbo+W
	OUUvVxprL9Bjgit9uo2eVb06uz/nsjAdRjAXQsY03NSEQHVbT6bv/L6MCFA7weBwOi61jQPxf2R
	mE7gkkPAQwDlrA2rIdG3i9y+5tErb8etQ/zu9kZYbV8XnVr/1RgTKCSy8kLop935RfSogES+rM9
	fE6uSzVK6NDM9itxkHqMXDPDMitXSaNoVoudMA822RpdSXkImCUswmJrldwxdR1CfHkmHPlsOHT
	DQ+KiquVV3T2jxMfWZD0xI/0rA3+NBWP1hXmXclK8ID5p6QUFcQuF+QIHml2Z0BSofWON500yTD
	vFNULTnY
X-Received: by 2002:a17:903:120d:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f1ba1e3ed2mr33876695ad.45.1796422815106;
        Fri, 04 Dec 2026 14:20:15 -0800 (PST)
Received: from [172.17.0.2] ([128.85.38.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm19210995ad.30.2026.12.04.14.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:20:14 -0800 (PST)
Message-ID: <6b133c9e.1f44ca38.31d8a8.e84d@mx.google.com>
Date: Fri, 04 Dec 2026 14:20:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5197786458084759803=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: L2CAP: Fix LE credits resuming channels pending security
In-Reply-To: <20261204202912.1336184-2-luiz.dentz@gmail.com>
References: <20261204202912.1336184-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5197786458084759803==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232408/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.39 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.37 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      23.79 seconds
CheckAllWarning               PASS      28.30 seconds
CheckSparse                   PASS      29.89 seconds
BuildKernel32                 PASS      24.70 seconds
CheckKernelLLVM               PASS      25.41 seconds
TestRunnerSetup               PASS      569.33 seconds
TestRunner_l2cap-tester       PASS      15.31 seconds
IncrementalBuild              PASS      29.50 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v21,1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
WARNING: Non-standard signature: Assisted-by:
#128: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#128: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 31 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15056103.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v21,2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
WARNING: Non-standard signature: Assisted-by:
#127: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#127: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 231 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15056104.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1291

---
Regards,
Linux Bluetooth


--===============5197786458084759803==--
