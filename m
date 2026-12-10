Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881067;
	b=ThfXiMXVLKbnRsn6KRrNJ5WUvfyMW2//fzVkbCnhQlBt8Y5i7IElCeDR4975/RlzRDgr
	 mYdLBcRWIF/Vo7BgWViLHVmDy56I0vjQYwNxGo6U+DZP6ZnByAfJ+MKeijjMSVBhv5n7x
	 eKjT5Yz+iDK/0bSeFKJjkIAd2twM1NkjSTFIDofyPbmjG2gLZFNh5vR2/bUY+g4xVu90e
	 1cEk2tP7xEdPUedVna2yRelAqioptE0hSww0WurRsEX0VXQ1kVet9l8R1wqOSPt30fCtN
	 TvGXeJW3js2bsIyxZMV5LP11eXGSAW/NHYFSoQ8ktu3yKUNRpqiap30xDXFCp5tpotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=vHCjAmup5wJLF8v7M/pnf1TLy809PET+qwCOLihXOy8=;
	b=Howa40wkcDaJPIt5Sj4gPFodA4sI3gkONhCow7hEbM0KS6s1ywaSskJTXNTumY4SZ+mh
	 +Tm0u1mAWqxP9/WMxGxJ+e+zy+uCjPUFxyubosvNa7P1SEP1xe3ywSCPeynz83ovPhB8Q
	 IKWrMk8+bxOyH1tZId0I0yfyMwOJZt75IqbzHRxdSGjGcSme1Hdm+XwDwlnex45z71wo7
	 NgALoKz/kz5wPgJHo2AbFiWluqU2VuCijXWtexIcctdcJiaofKM31FREh0h2/dWmdL0cn
	 RWSagvpNTi3TWChDPJtE7zapqtv3qFlIoLtqvqjpWVWYCXL2BWnMZqex5xxniZO7QGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TC6thXyF;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8159E606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 05:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8159E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TC6thXyF
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so2479966c88.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 21:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881066; x=1797485866; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vHCjAmup5wJLF8v7M/pnf1TLy809PET+qwCOLihXOy8=;
        b=TC6thXyFSPuYWOVGuLtYxFUrNp9XGyD3ohOtjiElhK7KSKliNM6pNa5dmjL0TJpaHw
         ENE/QJoK85Z3ZWZCby+RJy3A6iXTjFmLaIfxAS+xT2wPY1Bxaqc1wmYNkKwnQPVixg9T
         +bkfLTuD+F1UazMcyPd5R4OnXpP/j3qRYiwA+Aar8cm/yC+CJGTyUZzKKkzWcTDmathb
         2O1zVwHGKL6bEu4KdAnQlCrohzNehVrfGTUOFE7EMQGxvuE21h8BDBip+D3pQKyskruO
         Y0UygpTMS653oY3yzFOFQin8vbfbef3mzR2AhcUm31lQP0HZN60NYOAz3BZXpbwVT2hc
         Woiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881066; x=1797485866;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vHCjAmup5wJLF8v7M/pnf1TLy809PET+qwCOLihXOy8=;
        b=LoMAMVd76+SFLkKxFdbXbWvA2YUtmPAcG2wXQbrRCgFn8iVsw48k8JxJmj8RAzNLAX
         +m1okll0b9uN+hPKjNbeVrNoOQIb+sG6t8p712TD+s3OT/ovTSu2jHKXr6rmX3JQxA1d
         bwUuuOE/DFtw08hTcWJCsidWKZ9pKpyWb9mJDuAnntzs8zRDEcHo7d6eyb1JGXikzFAJ
         KoN/V5siEH3kZNQECYSuT0AHos1lF1d6pZK4pJV/7OK8Xy2/V/Ie3PYRfqGGElM4IVSB
         ddAaA2e3hDTPoNSQQE/jks8KtFKLsZj+kWDJWHYEBK70w6Q2GFw7deg4xewcMCmjrlUi
         OP2A==
X-Gm-Message-State: APuU4Z+Gkhq6nPaKZVJx9i0egBw8zXdwv/B8k2Bvh3gxIn1lAgMuWG6D
	ZW0xlkW4Ybaaa/MztnDAXHJlJVJQQGjmVSlRd9ZrpKacfYiy1aLDmZwR9qkqbw==
X-Gm-Gg: AZFdTZezSsnWPjxpMPPEGcefkY0wTk9xfW4bAYsfnUegr1CBMfw3nY6OpI6/bqCyefu
	8spIuGiCPN+Yp8zLmqjGefH0ndwuQoibHdD+C4EHXnStD4SPgMlsmv4jvdiTbDWvD2FI6eSvcEj
	CW456U1INPrRctZVSBSejjnyp1VZhGkn6kk+ZZ6sSl2Pe4OM4+aYDiDXLqfguUTG3dF2/BKE8TB
	K8Ht45BeMfM7UFHG13Dv8kck5mvSx8IcMIytgBbJ65dDzKjSisgRoq0VcmnWrX44natetkUoKdY
	DX1jC3PpLcRcsrDUsLbOqMPzk3iY10sXyJKc06l6oNt55S6sblL0tjDV2Y6wrRIMRL+RqPWKGvQ
	cchELEfKxT/Kv9UGKIdRnrt3uBwAI615OAzROGaPpK2SgXda7d1b6t9ujZ1j4zcVI62xlmWWWvW
	SqCj8pswIDL3XGMGpLyyH0jbCyON+jkQo+TSLUX6ltbtM/abwDl8wxcP14DSUp85qv1m44yNQOm
	ac4cY38k8fu5Bs5LmuxEJhiZI2T6DS37U1ePzz8/JqP4xxtstaVO/xW3/N5xg==
X-Received: by 2002:a05:7022:1502:b0:1b5:f642:c999 with SMTP id a92af1059eb24-1b5fe848b50mr4599721c88.26.1796881066344;
        Wed, 09 Dec 2026 21:37:46 -0800 (PST)
Received: from [172.17.0.2] ([40.65.56.226])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe657a6fsm13731756c88.5.2026.12.09.21.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:37:45 -0800 (PST)
Message-ID: <6b1a3aa9.2202e4f1.36e9f3.d443@mx.google.com>
Date: Wed, 09 Dec 2026 21:37:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4314528375105756144=="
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
To: linux-bluetooth@vger.kernel.org, brauner@kernel.org
Subject: RE: net: don't linger when no task waits for the close
In-Reply-To: <20261209-work-net-linger-v1-1-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-1-d45eef1440b2@kernel.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4314528375105756144==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237583/

---Test result---

Test Summary:
CheckPatch                    FAIL      4.91 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      1.24 seconds
SubjectPrefix                 FAIL      0.36 seconds
BuildKernel                   PASS      30.46 seconds
CheckAllWarning               PASS      34.43 seconds
CheckSparse                   WARNING   37.14 seconds
BuildKernel32                 PASS      30.15 seconds
CheckKernelLLVM               PASS      33.51 seconds
TestRunnerSetup               PASS      733.25 seconds
TestRunner_l2cap-tester       PASS      15.50 seconds
TestRunner_iso-tester         PASS      12.91 seconds
TestRunner_bnep-tester        PASS      3.11 seconds
TestRunner_mgmt-tester        PASS      88.74 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.56 seconds
TestRunner_ioctl-tester       PASS      4.61 seconds
TestRunner_mesh-tester        PASS      4.45 seconds
TestRunner_smp-tester         PASS      4.30 seconds
TestRunner_userchan-tester    PASS      3.18 seconds
TestRunner_6lowpan-tester     PASS      4.40 seconds
IncrementalBuild              PASS      34.30 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[6/6] selftests: net: test who waits for a close with SO_LINGER
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#140: 
new file mode 100644

ERROR: need consistent spacing around '*' (ctx:WxV)
#420: FILE: tools/testing/selftests/net/so_linger.c:276:
+static pid_t fork_closer(FIXTURE_DATA(so_linger) *self, int *done, bool catch)
                                                  ^

total: 1 errors, 1 warnings, 571 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072808.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/sco.c: note: in included file:./include/net/bluetooth/hci_core.h:151:35: warning: array of flexible structures


https://github.com/bluez/bluetooth-next/pull/1330

---
Regards,
Linux Bluetooth


--===============4314528375105756144==--
