Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766338;
	b=bMyvpzulUVmRtLF15tq95we8UjkOWQ10kxbLDailX7x0PBN9uvQLxYj2Qp5Ob5J4eapd
	 3Cdntx+sylYnkicL8p8243//dbPB2hQl3ZsJwMk0QGysp4DyQIIsaJksKokrXkT+c/MCF
	 TEAMtvyTiUnBREuNHczvdUtOAxSTqzDK3ymjc/sgP69PT6cW9R6UUG/ulVa2qVTz17tlb
	 eezGnh7Ap4/8wqWJ5ceGLlaQyvWcS7aMvY822x/485Lr+qjVCm2mP3jQsTH/BIotO7yqY
	 ypwVAYOFlNe4vCNApoY+itvLu/5Tuy7rjy5op7pfk7ZwQBKcy3X7fah4xGSdZ2SbR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=p6nLq2nNCcF0v3iFKbuiMNDGK8yZVwhArF5BN6bjAdc=;
	b=4f2QVeVQkybsftypB0G5XpCMasj/3IriZ6+uhHD1y0Hi36SE225ZZQLi5m4KWcBeuXH0
	 R8rOap7hSJppcL9Zqe/FrhZyofZxv7viL++UyZ+vWPphdm9GKDbpVOnNYuQD/EySlfOn7
	 LJ08Lv5RKgDJg3VJQMr06jaPeDYKmmD0gnExDeEIFZHybIHJvaskkwV0mHKCHNQMCuFY7
	 i7Q3E6SVsA3qspbuXXAacxnUzqRLZnuXR253fhNXeVvmzLe9uTlxhscvBVriQCKNbGXKS
	 +jzj/cpkenXKX3H/wN18IEdLNV4GQjsGejF7TrMLZW1jc/T6+TVnMWYUuguDsqWM/SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAoLEMTd;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046B3606A330
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 046B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAoLEMTd
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so376660c88.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796766337; x=1797371137; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p6nLq2nNCcF0v3iFKbuiMNDGK8yZVwhArF5BN6bjAdc=;
        b=lAoLEMTdvK92vwS/L86diSo0KwMRfG4GEh0v20c69rg5BU1GaWqNtReAW8COIY77Ab
         R5Dy6rsSF4G28/l0zx4aDbuHKs/zSV2WdLz3DdaVM2XWvIl0JXTV4lygKd+MFtksRAjJ
         Xb4DVI02zpQkaq/ulqsoOYpSoCo2xQopcvD5RnB0oO3vbEcknBdbVvC4E89UMVLW2pwT
         yxtr3qnCHFkij7Ts58kSrbogV1JWK3hgqHwnd+Z4rE0+siAhv4axAEpbxWCYX/DpLotu
         QnuhTL/Fa6fjEFCAOcCgH1cUS9tHOa3GCm3m7J6+9PZEz82PX/8LgnYv2+vJtXNBdOi4
         hWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766337; x=1797371137;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p6nLq2nNCcF0v3iFKbuiMNDGK8yZVwhArF5BN6bjAdc=;
        b=G4G3PXt18qI09hPeDnKgyStX/RwA9K9AgRK0wi+TixdrOd90z6COudrskAVElEMCxp
         37zN0j77o20Yn7FQNzY1lIIOSZmP7PCkhtjiJJ7w6ScaUbuieYLOCnlp3mQvmUaczjkc
         tyPbzO/qJbDoRmllN6uknIbW8IIQxRp8VT1+dM6jJPBlHMSqPp1W7PGMYugz3mPzwgNE
         sTht+y/7eYDMnIAq7mzBmy3wyZKzXKSYUn0N9YGUUyMLwFHY/KyfTui0OlwTvOQO4bpy
         ApX22W0Q6V8NGs8t9ZW82f5pbQNpmoO84TZBLJ2M3GM61izDSevooAgidHGllIoRoybA
         TcCg==
X-Gm-Message-State: APuU4Z8L3S+fEmtD5F34x1i2Vp1LiqPxkiQekQBGhYLZK8MjW8OidyWW
	aUXleG1dNr3ziyhJ3sqNEHpUUCCgIXrsfQjo5vN5y5Xes+0K6fgSJ+VwULAhLg==
X-Gm-Gg: AZFdTZfqTfFULGaX2QfzgLAxIiOXSM8PKg4dTo768FSrDc5do+5jsEXhzXoNhXHuuO8
	JxFic01hzA3XSdXv7JFuFlvjTDQv4TyZqZP53sPwwGketR1JUbDXPZwTNK12IOXIY0bJeQjbLRc
	gaBQ52ypQOzG+PCv1eGBjTBY8dTCKfn3t6hHrWEboEKBoOqyONyvc0R6wtmMXYajQCKYUSR1VIM
	ZsBIYaLHcp0R5FclN5foI0kZjXi6w4U+wxxgy/Q54zDcZf2rT3ejvWDa85UKWiWkBbSKN1pnHEQ
	tXPKc3nPshVYHSEkqsk0TWII8W+6SwkQLl86JBNibwqDOr2EIDOwV4stwPkLAI4FvV9sqG+voiS
	3XXKaesjxJNh5p+hotpaN0jrGiVeD8+/ub7kNnetNDa1cPNljQQwwnxCl1eFJP+19SETw3oEWeB
	5Qwk9/o0mRc2FVCFvMAwGLwdhaSLHl0pMMlxYgkt2GWSy4aevVHfYLUUrrZgqa8/xUIH4V2PXRQ
	sjtRnisYJxUtcguofXPVdDg6TpnycbPmEGbWkLCyGvtUPeZeWhzsMxvkek7vQ==
X-Received: by 2002:a05:7022:b15a:10b0:199:4f68:7710 with SMTP id a92af1059eb24-1b5fe71388dmr383517c88.2.1796766336664;
        Tue, 08 Dec 2026 13:45:36 -0800 (PST)
Received: from [172.17.0.2] ([4.242.198.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm639022eec.16.2026.12.08.13.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:45:36 -0800 (PST)
Message-ID: <6b187a80.be2e0958.23fe2c.b625@mx.google.com>
Date: Tue, 08 Dec 2026 13:45:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7373370659482589167=="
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
To: linux-bluetooth@vger.kernel.org, akolesnik@astralinux.ru
Subject: RE: [BlueZ,1/2] gobex: Fix unicode header length for non-BMP chars
In-Reply-To: <20261208153101.203238-1-akolesnik@astralinux.ru>
References: <20261208153101.203238-1-akolesnik@astralinux.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7373370659482589167==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235863/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.78 seconds
GitLint                       FAIL      0.51 seconds
BuildEll                      PASS      19.44 seconds
BluezMake                     PASS      293.19 seconds
MakeCheck                     PASS      13.87 seconds
MakeDistcheck                 PASS      144.04 seconds
CheckValgrind                 PASS      354.67 seconds
CheckSmatch                   PASS      280.17 seconds
bluezmakeextell               PASS      99.20 seconds
TestFunctional                PASS      1183.20 seconds
IncrementalBuild              PASS      297.29 seconds
ScanBuild                     PASS      1122.63 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[BlueZ,1/2] gobex: Fix unicode header length for non-BMP chars
WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#123: 
ERROR:gobex/gobex-header.c:130:g_obex_header_encode: assertion failed (utf16_len + 3 == header->hlen): (27 == 25)

/home/runner/work/bluez/bluez/src/patch/15067509.patch total: 0 errors, 1 warnings, 24 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15067509.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,1/2] gobex: Fix unicode header length for non-BMP chars

12: B1 Line exceeds max length (113>80): "ERROR:gobex/gobex-header.c:130:g_obex_header_encode: assertion failed (utf16_len + 3 == header->hlen): (27 == 25)"


https://github.com/bluez/bluez/pull/3000

---
Regards,
Linux Bluetooth


--===============7373370659482589167==--
