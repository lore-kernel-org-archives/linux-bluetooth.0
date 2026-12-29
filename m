Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517370;
	b=35wNWJ2gx9MPOfB66gCo8wkyPEvT/JrIfKYY5R2ZPPA2bVtJ+gtEX5ev1AFnunkSQk28
	 2KyZefUEBLgxC0+RxL3BRwhtZoZnNZBXqdqWur6a3dJt7yedSkkLMxVQpIxxw6NLySKxc
	 eksTQXqVIG/Ytcz0VveFEGCGGRV7YJvEnBghY1s+i+UCCe0OMoyu4uLvgrCVlvfPoI29N
	 HTgYpSVZlXL2VszTs17L/d4tpysqLsDIvyfAVs5KZ2URFAy8EtNlkjsS02pVEY2pevjs5
	 x8Khv4DU6D5tsIBa5YX5+YhskUo1tClP7WABIL3ticJLaC8w46UWS+I00fyy4cVmHlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=VEHWZ9szbuHR0AQSxBfFF0StgEEPM8tH/NJNHKUeYp8=;
	b=dqD0GmUucTeQjhbFoE9EtHmwBav2ekrgPbpZzMqtz1AFX6b3cf7oDQraSJzzFMDXQAxe
	 Xf0qz76XEhigRutTWdu4Eut7+DhPg1/1Kf+rarAfi8M3BAGRBjrVa6EDgtN/Lo0Nqu1hi
	 kTDw+F6P9UAldRWWFQ8B62PkTLVOJ1hLXW3g1AjoUySN7LOto6UV0ycrUi6jCh2xDzkUw
	 WEWDwM/Zj+1NSQXR1Nn6D//hvFGHgcj8xvSegvZmoz3Uref2q+flBZNbW63KVhEphTPdL
	 xXWViYv/mc+qhS+I2WN7MHdD4cWgXmkizDbuKDPnHMZ5LiINnVRepQdidOWiRjsqCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzV0eFZR;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C92606A698
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 04:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C92606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzV0eFZR
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f8418cf993so4983135ad.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517366; x=1799122166; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VEHWZ9szbuHR0AQSxBfFF0StgEEPM8tH/NJNHKUeYp8=;
        b=fzV0eFZRL86ZzPp3rr/I2b6EDQYtDB8Z4oj0HwNDgZkIdG6nGFFyyle/EezpTfoIsH
         amZGoptztQmWuWDPQF6HLnMaM56rWl/7JLH+3B00cevYRV4pEvYylh7xthVE404OI8fX
         2tdTAP6ScRVOP7aCHcshwsNgFqiKuicXAC8X973cqGZUErafCQGGrtgw6DQj8B2PXRkZ
         0d2Z4FRkQkTUZokSWzE1BbiZoJ6rfeuoKekpeRwNKKYnj+JnMMCx3UB9RTr7QMvYJnvY
         FVczZpGYkt8JKtAW2rb8cpSOPUMsZ38DuMWJEQUKkYTOE7JTf4+D6QFCzk+xpBwbY0o0
         DkjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517366; x=1799122166;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VEHWZ9szbuHR0AQSxBfFF0StgEEPM8tH/NJNHKUeYp8=;
        b=aAd3CDA9WlDwKGK6hOLjD8RNN/tvNvDJr7cUPGfAygTphjHHb/JcL++/g/ireqzElc
         Iz1BKPyIeSRUhO/eRGI/5DVYCyp8fNp11qQic/BSK/P66RvxYrv2WGhmSzn4v1y+38HU
         QitbtwPQ4tm9EMlNnRClwI9GX5IQY7UCooraGpn5he+0H4KnqEcrPMPAGM4u5CQ/A6gk
         59jGGwXuvyk9D/l7OTYtMxhdFs9+L4s7xGuIE6pMazewnrpQmH5tDcy2/H74/mvWR7SR
         Ry5WyaheZeZ463SfOz5Jj7qGs68cmW6TVQO23vaZcDkng9KGZoOyddWxy9o4qeguXSUP
         C1/A==
X-Gm-Message-State: AB4q+uH3nRie1tw0ikhFbXTbof8uAYRKbAUZHh3EnxDt8jVTPizVjoM+
	ooAJ8suXNnuOGcXsIaI31p5yVlOgWiQnOr1VSqbSU4M4GGFxzBO2y4y/EOl/YQ==
X-Gm-Gg: AZFdTZfpNYfiJKOuUzxaqrS1A9TtIwAeSacXO4sIErDf8bn4y8E9/01riizhh9u/Or3
	/+rb4uIPv052pvhlpXMh0qfYToCuOgCvn9HmJepWkbNtGNet16XDBGZ7/KvNB4z7sYdDNtMy4XM
	YZpCxanTRgXUYan1V/6/WwNNtfyzL4+xfeb5nlrVxHIs6wYh5wVs8USTbQN19g+h61JCHtJaZnz
	gHmN8xdIoa0fb4o5lWFlFG0Q/kQSArX5sKXON+iGudtL0QbeXH5PJHLPm7May7XQrZKUHbYhlL1
	LipuimVqJ0I5CBiaUvCNSBM2gyd9pb0NMUAlEh1qWE9CYxyVotfPT9cu7coq2PmiaQfLVWgjF+L
	H96cnhLtjnjXoHTBS+E6sJV4/uAxNStznhLuv2fT3per8mNG4NqsZxaiQ7MEHCLilL8OcG8SxRd
	FdzLScLGU+d80Hf31ZAoqj3JtAkFRvCs0IzwyFJvkkobigkeQI23mDJF9uBvfgzpop0vx4LXJ+r
	/ILiYqjeTloupBPM2bRMkcdQUndMwqGMkeaM5bUjMXEzXoI80xemON0QdiNgk+BpZF7nLIryni7
	CGKs5YQITqUrcLMBDpDsSA2q8Sbc/4kxloKi2+VdJytCdo64KWNPigdrOMA=
X-Received: by 2002:a17:903:2285:b0:2f5:96ef:d4d with SMTP id d9443c01a7336-2f7723823dcmr195228695ad.53.1798517366233;
        Mon, 28 Dec 2026 20:09:26 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-92.us-west-2.compute.amazonaws.com. [3.42.157.92])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm182620845ad.39.2026.12.28.20.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:09:25 -0800 (PST)
Message-ID: <6b333275.adb87f45.1a896d.22a5@mx.google.com>
Date: Mon, 28 Dec 2026 20:09:25 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3066084136450224425=="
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
To: linux-bluetooth@vger.kernel.org, merlijn.sebrechts@gmail.com
Subject: RE: [BlueZ] policy: Fix A2DP staying down when HFP reconnects
In-Reply-To: <20261228214539.59617-1-merlijn.sebrechts@gmail.com>
References: <20261228214539.59617-1-merlijn.sebrechts@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3066084136450224425==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255691/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.23 seconds
GitLint                       PASS      0.16 seconds
BuildEll                      PASS      13.26 seconds
BluezMake                     PASS      205.30 seconds
CheckSmatch                   PASS      186.62 seconds
bluezmakeextell               PASS      65.78 seconds
TestFunctional                FAIL      1489.75 seconds
IncrementalBuild              PASS      209.86 seconds
ScanBuild                     PASS      702.83 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[BlueZ] policy: Fix A2DP staying down when HFP reconnects
WARNING:UNKNOWN_COMMIT_ID: Unknown commit id '477ecca12752', maybe rebased or not pulled?
#125: 
Fixes: 477ecca12752 ("policy: Add logic to connect a Sink")

/home/runner/work/bluez/bluez/src/patch/15131450.patch total: 0 errors, 1 warnings, 22 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15131450.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bap_broadcast_restart[1bis-hosts23-vm2]: failed on teardown with "pytest_bluezenv.utils.SanitizerWarning: [btvirt] ==152532==ERROR: AddressSanitizer: heap-use-after-free on address 0x7bcdb39e88d0 at pc 0x55df9d1c2f6e bp 0x7ffd67366e10 sp 0x7ffd67366e00
    READ of size 4 at 0x7bcdb39e88d0 thread T0
        #0 0x55df9d1c2f6d in timeout_callback emulator/timeout.c:47
        #1 0x55df9d1d2015 in timeout_callback src/shared/mainloop.c:271
        #2 0x55df9d1d3146 in mainloop_run src/shared/mainloop.c:125
        #3 0x55df9d1d5a6a in mainloop_run_with_signal src/shared/mainloop-notify.c:196
        #4 0x55df9d1101c9 in main emulator/main.c:417
        #5 0x7f8db4a72600 in __libc_start_call_main ../sysdeps/nptl/libc_start_call_main.h:59
        #6 0x7f8db4a72717 in __libc_start_main_impl ../csu/libc-start.c:360
        #7 0x55df9d111044 in _start (/home/runner/work/bluez/bluez/src/src/emulator/btvirt+0x156044) (BuildId: e81c2df6b8b1b5d9ad5e181b2f1866057bb860f3)

    0x7bcdb39e88d0 is located 0 bytes inside of 40-byte region [0x7bcdb39e88d0,0x7bcdb39e88f8)
    freed by thread T0 here:
        #0 0x7f8db53b03ff in free ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:51
        #1 0x55df9d1d1d6a in timeout_destroy src/shared/mainloop.c:252

    previously allocated by thread T0 here:
        #0 0x7f8db53b160f in malloc ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:67
        #1 0x55df9d1c56c5 in util_malloc src/shared/util.c:46

    SUMMARY: AddressSanitizer: heap-use-after-free emulator/timeout.c:47 in timeout_callback
    Shadow bytes around the buggy address:
      0x7bcdb39e8600: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
      0x7bcdb39e8680: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x7bcdb39e8700: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fd
      0x7bcdb39e8780: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x7bcdb39e8800: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fd
    =>0x7bcdb39e8880: fa fa fd fd fd fd fd fd fa fa[fd]fd fd fd fd fa
      0x7bcdb39e8900: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x7bcdb39e8980: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fd
      0x7bcdb39e8a00: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fd
      0x7bcdb39e8a80: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
      0x7bcdb39e8b00: fa fa 00 00 00 00 00 00 fa fa 00 00 00 00 01 fa
    Shadow byte legend (one shadow byte represents 8 application bytes):
      Addressable:           00
      Partially addressable: 01 02 03 04 05 06 07 
      Heap left redzone:       fa
      Freed heap region:       fd
      Stack left redzone:      f1
      Stack mid redzone:       f2
      Stack right redzone:     f3
      Stack after return:      f5
      Stack use after scope:   f8
      Global redzone:          f9
      Global init order:       f6
      Poisoned by user:        f7
      Container overflow:      fc
      Array cookie:            ac
      Intra object redzone:    bb
      ASan internal:           fe
    ..."
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts20-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3110

---
Regards,
Linux Bluetooth


--===============3066084136450224425==--
