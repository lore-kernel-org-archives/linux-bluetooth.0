Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470852;
	b=wJz6EqHH9FzpizvOp+MaWSU3Q/zsB4ZmN9KR4Fm2O3mAC8QSNM+E+m/I+UmQc/GjasyW
	 P8JlwO9ibT1UIrcmhIxqsDwrx0Gh0PXPvtZoM1P22g9TvXOTs90iyKkdKmoEuCzqSvxsy
	 CvIuLCwdvqd3N9JvwmJ3I81quVOyuBqx6xGFO4GIRRtSlrs3SopPEwvvAJD/yF9ArhDvk
	 LvR7lNJ8BIuC9YWH3YV40TMIefROGHzNe05m18II4HXxdHez7Z+fO+60+TNVUb9aPz0qs
	 MkDQ+tDKeYdW8iDXkgKG/7WAr4ZoxUUVL8Im/kwoBspN8AWSKzkGnI6GFiTnA79vjNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ay6mwnRp58e2yx/Z5ebZ/6S1unwgL9kpfAHlUSJ1hko=;
	b=D+JBwLD0gdIDswJ9fXpYEhCyWxfLtwnazedquH/dOw+j0kpE9q/0oD8ta2NM80MeTzxa
	 +EvQ9FfZfcme+ZMuHlFwfXq6HD37+hUaOfso2wWOEfWtwFpltCqk5DLkI70NRiWCf5wMK
	 3n3hM/PSO4yCbTf1WYTikd2hwREt55OR0eeNi2wkbmsfDfoKHNFWrtBynUXXLCBJ+jCHH
	 6tRfNotp2EAF7O09nKYf4A58zO77DFdehnNrutNtlLLEal+sViGTr4TyZUtN1rPWUKUqH
	 N8S+s38r3xUuXbKkkAlE00tjuA1/XDV6Rx7ZSsUCZMsY2sKWFxGzssM9thCt/Fr6lpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyWXJfmT;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1A4606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 01:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyWXJfmT
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4b8587b395aso201391fac.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 17:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470851; x=1798075651; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ay6mwnRp58e2yx/Z5ebZ/6S1unwgL9kpfAHlUSJ1hko=;
        b=kyWXJfmTWgNetYa3d3hBasSwutWMr1vwiiU9EWe8cFMdQZibWgjVQVC76GllYNT0qt
         YuUdK5IRB2lhrlvFoQcPXh3RkAaP/ZljXHwo0K4g6vBaH7l/pJWxxv+bqZC0v6RNp1jA
         itHwrhXIil77b0IVd0gRJQo3FwrHYtjnFoo+MitPEaJLyPmFis+xdn/yx/YmaIJLRHLA
         tlALJG+kmnUnmFrmDgEN8FD9UOwCO46FgSSjBpD+eSxo2TWX9yyZnq0laHUqFHMuj76r
         5VEdvycW8ZQZMGa6PwUULKjiF0nRMZw7fUVQ7sbjkaN5fvEeeSiUqlNR189gpOx7696l
         Vp8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470851; x=1798075651;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ay6mwnRp58e2yx/Z5ebZ/6S1unwgL9kpfAHlUSJ1hko=;
        b=QDjBbAvlJn4dilrGkZ3RLaRqVMTkogeSca1bkvr9JqlJyVY7h1qRbTdPWltlwCgV5u
         k3wm4fyt8BB6jDOeyPErss6QCuc4wfcA1iFff+OAW33I64fY4p0ttYDVPTzBqAT2ucwK
         ZkA2FsY4XIuKA0Tcy+rLanOf7LWV3ohL0MTtNHeES+n9xuhFmr/ocKzDPWNouMnO1pU+
         aI82c9z3aqbGR8G6jKWnRUEJiJTJFTSJVnyGczlTX4DbtFwBZDOij9zDbVU5AIFM995W
         qO4DgSYNw93FnzSuaeTBSKRaOxfXC0PeFzMdCkvpcASnuLzDnXrCUlqu3jwmwOrLplIp
         5qSQ==
X-Gm-Message-State: AB4q+uHSAxn1gi9JyOBpCL7sj7YKpPAIXqJ2l8KFrr+KzIjABRIi4P6S
	9/giNb2gYpUV909+Ezxqlq6qOClZnZwYsDtzhrplZ6MmIkDQHctZYry+8GMTvg==
X-Gm-Gg: AZFdTZcXOwrvbgWmZk5F5dIQU2bXMpb2AP/y6T6SsCdkxpyefRrQXp/Hh18xVbxH57Y
	UvTTJFMtnTEQ0ydfVWZNr9NI4JabUe1wafoqdoOO68llrzYrJI3o71gqAx+wWJbJH+eDYyqGnhT
	86HWAW0v1py4GxehwR0Azj3CJfpsECw5ewJGKOqEB9gy8OwTzHe/FAZGHL5Xf6zloiXj4zUNvGL
	be6OXUlZ5EFttR2nak+RmFG0ivOjX/5qbZNC5WjgA2aM+geGhRbMjEKCaHsWv5yN5Jq8QkExsHH
	dGzXiFO5GZH1/Zzi7gfGLlP7c4ZaDJKLU7qWmpCOpgJrTiOdnUloJCKUYBr7JYYnTHvMlnD4eTC
	9EHy/UIUqWUmc/vdZD5mZxZ7OI1w9KjXnPW10T2XmvESbfoZSWaGXwYcbhBBEVWRwMDgLsoxEwM
	CrCs5S23eGgvw5zyYaS78WHlb4H1nXq2A08YdueG15gMQ0q3gMD6i/0+u/coLpAhhJCzatdXlMD
	Fi+x2rLSADjGfxgzlvaO0lVFcHXc32lF+uST2DFW0G8FgqcujP4vY+PsQ5ehUedUnwaXXpP5/Q+
	H6FTEXa5UhGNmEuFuGpHvnVucoXv7co=
X-Received: by 2002:a05:6808:3384:b0:580:4260:4d4d with SMTP id 5614622812f47-58272978900mr161795b6e.11.1797470851107;
        Wed, 16 Dec 2026 17:27:31 -0800 (PST)
Received: from [172.17.0.2] ([135.232.201.69])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf607fsm5657681b6e.5.2026.12.16.17.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:27:30 -0800 (PST)
Message-ID: <6b233a82.78f81aa7.1dd0ea.7ac6@mx.google.com>
Date: Wed, 16 Dec 2026 17:27:30 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2450472831281711052=="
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
To: linux-bluetooth@vger.kernel.org, johannes.schneider@leica-geosystems.com
Subject: RE: [BlueZ] network: Fix leaking the BNEP setup socket
In-Reply-To: <20261216222454.3823960-1-johannes.schneider@leica-geosystems.com>
References: <20261216222454.3823960-1-johannes.schneider@leica-geosystems.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2450472831281711052==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246022/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.44 seconds
GitLint                       PASS      0.32 seconds
BuildEll                      PASS      22.42 seconds
BluezMake                     PASS      340.04 seconds
CheckSmatch                   PASS      340.28 seconds
bluezmakeextell               PASS      106.58 seconds
TestFunctional                PASS      1662.90 seconds
IncrementalBuild              PASS      329.71 seconds
ScanBuild                     PASS      1277.74 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[BlueZ] network: Fix leaking the BNEP setup socket
WARNING:UNKNOWN_COMMIT_ID: Unknown commit id 'b66774b48dd9', maybe rebased or not pulled?
#160: 
Since Linux commit b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in channel

/home/runner/work/bluez/bluez/src/patch/15100087.patch total: 0 errors, 1 warnings, 9 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15100087.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluez/pull/3061

---
Regards,
Linux Bluetooth


--===============2450472831281711052==--
