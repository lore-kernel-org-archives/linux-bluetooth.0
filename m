Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083379;
	b=UeLPgGIxwkkQpS8MeBgiOAffDye6KyFzeSfg0mBddGxNYxj/X2QwLYaEZGSXpn6FU3fM
	 TuWqQhp1EtMjvlEJFsr/c8Yc7qB9NiO7BPnr6uVhXpsPy4rj8ctT8uFRNRxHqizSBUx1L
	 2uIHBW0vf220ta2EEqIzKdhkpzYhe2hAV8505xJdub0tqKC4PEkx34BYcXIJESBwffbb/
	 VPsJCaNMFLyM7fhNARk4/HJ1uRdYZiNdWQurUD22P3PfR5dc/Co8AuuCz7FdyEihonpuX
	 QbwgBYd6bCm/FTHm425iMcuJQKf6NIf+9/FIoSvzKn7Du5qaJbIiMlY97tA+HvBkJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=c8/RCv6fcBb5yVqyRtwNl0j3AItgqN2iV6pQp2oMfTU=;
	b=lvhMkV3kGJWdOrqCSFKdsWEfPWqi5RnKgbsVPKImVQwJl5k++l4fNwj+0nqMbi56wZb6
	 /BMztQw9qSt4yGvsnX8lnS4zwbOrVGsrI5R082NgXh3rzkSSfVqCAIAlmoR6WxAz3hPLZ
	 m2rWayEC7I01cg7U+wcdS1giBUCY7ReHEUyZM43h8U/nLM82/llEXk8Vjzjfy89Qxra/A
	 xABETj4sDrTGH0zX45EyT0zzvjHsuaJLoLx8nACUCyG88kBf+xdK6jRJYW8Z3pID3PiBk
	 Ma+tpTOjAE6RyVn1pWiVNBYvE8zMajBuEwVY4TLW9ulSOu9TcEkY8lkNmReeoIE2zsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qc+ztoN2;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2DE606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 00:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qc+ztoN2
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4109361c88.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796083378; x=1796688178; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c8/RCv6fcBb5yVqyRtwNl0j3AItgqN2iV6pQp2oMfTU=;
        b=Qc+ztoN29ukbpEhcTFl/PJ0UviLXz4c0XDcIQSSeISzMDevfCveop12Bko/aSqsuBG
         QUYtZF8LyMvmYvXJ8S3rPvjMRECV+TF86tyHm/nQnFNJ6/+BMglRJabFk59ycUTmCktT
         92Q+p3g2gqivcGRQq/UfLTzRgoORIOjQ/EpjFGWAm32rheld/I/m8b1L8Ey0OuZrWrsU
         TSe7YXyGy7ipdJ6UdmmanXW3mz6475YE+nCZmxL8MmIaUOlR2uxZYhEqq77OTYubluBf
         bkYxEMjfLzJmi1kt41cXCZib+gAOBz6HlknG04H+TePa+0GwRmlweoMuAI8fvGSWZWhs
         L3JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083378; x=1796688178;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c8/RCv6fcBb5yVqyRtwNl0j3AItgqN2iV6pQp2oMfTU=;
        b=N5igUBD/z9pb6O3/MXDKhiUavGMHWfURjxU/RYhP6QEk/wx1kwmP6ngVxXpOvEdLqC
         iBlkb7LCgubUc6zizSbvV2rHw3s+/ZKIjZc6H+FC5NMFnIW1UZE+YTqRS84MSh0MmFK9
         bxzRjnpDs8HxAvvt1JH8kdYnmWmAfzbBUMrUnvMFIdeTX+gnCSkJRgArPn1qzQdvJNXv
         EZrP+VB5IcWlOtxOotSd5Gk8dwjg0VRehlF+4gaBL620xP0beC0/v0OMQ6imchm/x3MJ
         Cy2b7folZ7faNbSnENe7KzEGo+6BphRTv2Hjr45pHtaD4wKCkKDeoZwrrs7QITUbka0Z
         vomg==
X-Gm-Message-State: APuU4Z/KUgLE7MY/67rP5ooUnSf8A7Gs9zMk9DgnsByNyzmoM/1ShHXY
	X+1qObfRWv2V9DyXS+WzVXaaYGOIjAo2J7pYBY2G7BbEfru6VVU1Xi0yu469rQ==
X-Gm-Gg: AZFdTZcLOZT95wazC1s2rVLiHEEfJ2D8mIGf5DwvJL0UOrZXV9nUw/zs+UW7shK7lUe
	uTiFaKcWdhO/fTRAyMPiySGqDxJ3p2hTDKSwnWv6waLMDT/i65z84HXqVCUR02EKL6UCZRd6IQT
	3C4sJDMBGZFI4yso6ANNFKZDTX7JO2nNKjfhYeHzymU2b+UUdZAKb7WJfX22ZG7HnT92tiCQWFP
	TBIIt+jKk4/Am01g9Fu2CcJIAMguUqWMCdXHBY7PR5yiZzytQrGw75rutudg9KTwiggHjNaLnIn
	uCTf0sex/MZaob1y6apA7k9Ls7KSX2HFMQSzZ8Mjh3wYQHU0agfpdBZHbg3FuLVRfQmSSntsr+w
	sPVMia9/4rMB5ZL5IIiscVnkVxG05AQEVD5YW2nOOU9zECKf+l9c0moevQawkHLGOiAzZt8t5Vk
	83O57DqOY18mxpOTUy0/IvU9lIdFJatheP/t5QSY0qxHsqVEKXgV4Xqo/KRsKhLJIKQOo4dZYFP
	AbsnP0tJ0iC/vDVWNiMFO9vcGECVQ6pvl4YkhsLRxbtYt9h72cTDPbNXNNjlJQ=
X-Received: by 2002:a05:7022:f516:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5567b4783mr28340571c88.4.1796083377728;
        Mon, 30 Nov 2026 16:02:57 -0800 (PST)
Received: from [172.17.0.2] ([68.220.62.177])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm89941448c88.13.2026.11.30.16.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:02:57 -0800 (PST)
Message-ID: <6b0e0eb1.77c88264.209d21.cb11@mx.google.com>
Date: Mon, 30 Nov 2026 16:02:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7173362352313278735=="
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
To: linux-bluetooth@vger.kernel.org, seb.witt@googlemail.com
Subject: RE: Accept HoG Report Map longer than 512 octets
In-Reply-To: <20261130204556.357834-2-seb.witt@googlemail.com>
References: <20261130204556.357834-2-seb.witt@googlemail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7173362352313278735==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227285/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.38 seconds
GitLint                       PASS      0.86 seconds
BuildEll                      PASS      20.77 seconds
BluezMake                     PASS      319.60 seconds
MakeCheck                     PASS      1.07 seconds
MakeDistcheck                 PASS      150.87 seconds
CheckValgrind                 PASS      165.54 seconds
CheckSmatch                   WARNING   316.48 seconds
bluezmakeextell               PASS      100.56 seconds
TestFunctional                PASS      1240.37 seconds
IncrementalBuild              PASS      362.10 seconds
ScanBuild                     PASS      1209.33 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2,1/4] shared/gatt-client: Add bt_gatt_client_read_long_value_max_len
WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
#130: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
#130: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

/home/runner/work/bluez/bluez/src/patch/15039102.patch total: 0 errors, 2 warnings, 90 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15039102.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v2,2/4] main.conf: Add LongReportMap option to [Input]
WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
#127: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
#127: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

WARNING:STATIC_CONST_CHAR_ARRAY: static const char * array should probably be static const char * const
#165: FILE: src/main.c:188:
+static const char *input_options[] = {

/home/runner/work/bluez/bluez/src/patch/15039103.patch total: 0 errors, 3 warnings, 80 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15039103.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v2,3/4] shared/hog: Add bt_hog_set_long_report_map
WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
#125: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
#125: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

/home/runner/work/bluez/bluez/src/patch/15039104.patch total: 0 errors, 2 warnings, 105 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15039104.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v2,4/4] input/hog: Accept Report Map longer than 512 octets
WARNING:COMMIT_LOG_USE_LINK: Unknown link reference 'Fixes:', use 'Link:' or 'Closes:' instead
#144: 
Fixes: https://github.com/bluez/bluez/issues/2814

WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
#145: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
#145: 
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

/home/runner/work/bluez/bluez/src/patch/15039105.patch total: 0 errors, 3 warnings, 20 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15039105.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/2952

---
Regards,
Linux Bluetooth


--===============7173362352313278735==--
