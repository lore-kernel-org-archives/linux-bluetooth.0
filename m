Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646276;
	b=g3wF3de8Bp6w7VXWTg+GV8QEtOJEBpPV1GQ3Y4vxAS8Kub7Y2xhYoWKjeWla1dj1kQzs
	 fT7iIbQI+VrhlTfYYxhqtLEl6v1y9sbhlU84xPuva/Gd2W8Xa9IAs/LLrzgyItIY1U360
	 JqX0PbEK9koVqYmaY6w7OEv5pfeVC8SA2DYzQ6u5POduOieN6HYSZhoJvGPRiT0VzT3Bk
	 LaxMolFmacyXrzZ7wFFTlH7FS2IeO87v/O3HqYPfJWGI7PuHVndSY6qX7IH/Ax/dj2NQX
	 a/CiX44P0qAKkxdFIZvX/TTf0/NMDst8ijoRkK6zVEuGNUPwXWFSAqJX2JZyrkYBImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=EzbnVe5tYK2JsgQfwewbo9dePsW8SS/lW2HCUEwfjiQ=;
	b=hCdI7dmMFLFKi8CPSU6IHwPXKwINGMpjftciHcmY5fbt4HvlcGhRLjokplOiq49S75nB
	 /V/VFoQJs65KK2uEonSm8ueVZzJ1Q4QUGUa/FV5lCsn+kz8LkqTNvECTppKpD4TWShkvU
	 e2Zab3w1PgURiM210wIzzC/DwYAdUGOEu4lP/xFQLwjjPt+ALbWZJXYS/y3ogj5DBjyzf
	 sByvqOFet+2DnEDNzg/UhN04fZY8s7VURf73l9dIqrwod2R0z9oECRA6nuqiTx933t2WH
	 ozIri7/ZtlijYZ6f/hlqE5djs8rmDTfHu42ptVa5lz+8YVXTTxAabtM5jRNGaf5qrvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5Rmudwq;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5151606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5151606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5Rmudwq
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94f7bb4890dso1195979985a.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 07:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646275; x=1799251075; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EzbnVe5tYK2JsgQfwewbo9dePsW8SS/lW2HCUEwfjiQ=;
        b=z5RmudwqBOTjRyqqJcem6WPhqaejKMdGy1F3K//iWP8SHSU5vpWgpISP4oj+QizOTn
         QH8ldK8dMFynNb/gpPH4UacY698mdQZvmxYUmnMK3nvWXCamFIIuPTytqL2x+sZX4axd
         7y4icTY0O26OapGYxuS7OwT1TN08CXPEo0WySU4Ucp+QaHKkPYMKOacpyKxAaZH7q2NS
         iOAtuqJ7CqcWh93R/+doIUElMSN2DUsBH8u7kJ6uTnEBP0cYUH6HXFmgCH8pekj6tqKn
         jvgS75idGdpaDaGldHhhsoikz9dp+aL0YTjKDC6lrai8aYwo5abhqw9+iY2N96WVrABy
         d6sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646275; x=1799251075;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EzbnVe5tYK2JsgQfwewbo9dePsW8SS/lW2HCUEwfjiQ=;
        b=k7oxtR1VU3SS0EPTSQxPV9lz4cUCrknUbplxG43xVtPpAzV1Z2wXQp7aHmZU4ndtUg
         GjpiSGXuJ++wS5Uqrkz/EkzIsouuH6dF2p1UCMoLCUpAdzL5xkP+wbW3tpkS3Py7AcxV
         eV173PGFAgYT16FyVEHDFQtDnj1k9QIo3qmk3mJTkYLUZNOPBmekUdlEZwwH83t/GO9x
         g5qpt0pTew1M9wGC50i+LRi3TN1Yjpxah2QzFxvPMjTxzn9O1kPlLCW1MAVFWp78eo1W
         QhD/h6Pu5QZ2uymBNvGyirkkxlkZ+D6sF3V5jAFlljUaQHwzclSeM2uIUp2pEJdZx+cN
         NUig==
X-Gm-Message-State: AB4q+uE+w/vw4QwDJ2YT9TT7ob9kAzCG8fUxTg4X124ay3M6nnNwI7ax
	Yf9KEpr3YkINLRgMCvSgFiOmLrybncA6a7LkQYJAsyeoY149SSbS6+88GMLlNQ==
X-Gm-Gg: AZFdTZejg9PpcDngzMc+sUD6Xx8XSCBeIyyF/Y4IP62qH3bM3ZHx/9wSGe/uNJ6+pNs
	W26MtxyCm5hdM6PmFsBjpz7DBH4QtCcr0jkO67gaKjCoi8mumwLbTGbA4jLWKPHcndvIAd8SIpt
	9Pw0z2K5kS4TyQoQ12xB8YKWWhTx8NoI2kToYgRAa+1R81fCmiqLDImwJTHHxSjmFsyDM+aoZ1V
	3jFfMjp7gfjUocNx11c5h9HoZV1xjUgbYRF4n7zJEQB9Q/pjLXfz+ZwUWF3zZx1ux7cH60lrzEn
	XMY+HLJdEuB59eNxpNP/PIQpvyuynuODbWaeQTYRRZ6sQ3W/XXETGHGMCsAmEDC6ICWahlnHPPv
	Qp1rRjYDWzCStOXbJ2bpbOCS7yJqsR5AXInyikAE/gKnQLgJ8QgWiNMX3YBYtBTDRBZQ+s7S9rX
	10IFXSW8cE4HHzp0s9d5qtvfK6eHkPsbLknrzTj/d2UdeKHSvuI+VyfYvya1TS3bXRlNAnrsZru
	iNKt0BzO0iuMvh2LLfQZe/GOZJfxosvc7Xig6SXB+Z0tDMbOcgSoN3oRbhez0Oc5c85TLfIrBy6
	BXlkdZ8/OODtfsgpVDuiRrY/cbwT
X-Received: by 2002:a05:620a:c41:b0:949:5e26:e927 with SMTP id af79cd13be357-9562bb2d8efmr4974095885a.73.1798646274681;
        Wed, 30 Dec 2026 07:57:54 -0800 (PST)
Received: from [172.17.0.2] ([68.154.36.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9527177d31bsm2527558385a.9.2026.12.30.07.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:57:54 -0800 (PST)
Message-ID: <6b352a02.9ec87771.16a9c5.7cf6@mx.google.com>
Date: Wed, 30 Dec 2026 07:57:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5495127221534101618=="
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
To: linux-bluetooth@vger.kernel.org, 294305068@qq.com
Subject: RE: [BlueZ] shared/att: Fix bt_att_set_security return value type
In-Reply-To: <tencent_5D2AA06BBB75A3A5ED86BA0C9ACF613CF705@qq.com>
References: <tencent_5D2AA06BBB75A3A5ED86BA0C9ACF613CF705@qq.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5495127221534101618==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256909/

---Test result---

Test Summary:
CheckPatch                    PASS      0.46 seconds
GitLint                       PASS      0.33 seconds
BuildEll                      PASS      20.16 seconds
BluezMake                     PASS      311.48 seconds
MakeCheck                     PASS      1.20 seconds
MakeDistcheck                 PASS      149.10 seconds
CheckValgrind                 PASS      165.20 seconds
CheckSmatch                   PASS      323.48 seconds
bluezmakeextell               PASS      101.40 seconds
TestFunctional                PASS      1894.72 seconds
IncrementalBuild              PASS      314.77 seconds
ScanBuild                     PASS      1207.96 seconds



https://github.com/bluez/bluez/pull/3116

---
Regards,
Linux Bluetooth


--===============5495127221534101618==--
