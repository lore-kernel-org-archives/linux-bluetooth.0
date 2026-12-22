Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964322;
	b=IXKUTKT01cbMGmKJFZPg/3vieJCvJxuaI7A8T+Og8JCb+ndsQnMud3m+ey7cpc6ECCh3
	 A1D3e3m7vZroAM9Y34DsAsMNpB3Jm6xbM0TdRtOKvAQtNaEv5UcZLcOaY5NrjMKX2rEuo
	 gE58zN6CrnChy8EHPfQ7v1ddtCHf03Z02n6K7DTdKRoNEo9Wm3TuoP8z4hgdJSlFrczFL
	 W3WIke3feUnKA8jvQ+YUDJCKSIFC4MKQbQcBSWSbk4fABuT+k8lwb20dIX17ZYpxwQqXd
	 sqdHQCsqWsHosxdTB63kD0cRYZl+YRX4aLp2LGoyxNcN1B9CKZxSGfqfxgVdMhA7BzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=O8NCyNgFQ9TgWmA3OJK2Xkj4B5fEoixseNAALLqd9EQ=;
	b=PrJ9jUhwZzlelmhwWq4rxM2hWz9NYPf4do3CXeiNE1XtF71C1lwgXoQYzQ1wprUshTWN
	 sfEI1nonLL1Utm91okhd/oPB5eYnqBy4ceZOcksW2alZPM4c+XakiZVCkai7kpanmsdov
	 e/1JgvTDSJ6XoKc/h+0sUG+xWMPeVrj0FU8h0fMPPtTod6tjh3A2annTvRlrgy9+jRUuD
	 zkdXJBNflsbR3hmQhg9bdzGpaL3WtxXZ7N6fUvWrf4EgQrGRdKWZBb6F2HbhPxr0+oPc5
	 bF0qrDyfrvCAO5M+1VJxH1nP7qxVrc0I39fF6Uh07S4JrdMTC2BrB16yVhD/wTwS4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9UpGjPX;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1DA606A333
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 18:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1DA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9UpGjPX
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56073bddeb9so15652941cf.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964321; x=1798569121; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O8NCyNgFQ9TgWmA3OJK2Xkj4B5fEoixseNAALLqd9EQ=;
        b=E9UpGjPXgEan6VuMMbgo0xHPWGZu5hqOZGd4V3cJvhF4wEuhsXMGBFH9s4F0qA+l5L
         oYWTz1jopnTtdUHp6nJeVBDECNlDUEeBJg1R954Lxhcwzp2W6+VzLNk7twFHDiucOlel
         h+DlPeBbbGHlsQtVNgf2ZxtjNWwFCx64oplSm1y8w+GM8HwvpqjYYVzPGLqFLV9QvO84
         wYqY+JS2w6LRYexyiYydXIhXNcmDyWyFmgUdnJn3XUv0Nu5yEfzItqw35+kpCF1TiHdl
         t4NQXTWC8PPJS0vi9dqoVsxayFXM3en97rsvp3Y8hjduClJw/z5ZZMiryaeJvRkixeC5
         9FxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964321; x=1798569121;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O8NCyNgFQ9TgWmA3OJK2Xkj4B5fEoixseNAALLqd9EQ=;
        b=rx9WlREmiphF2WnNc9BO2UBNK+dz6KnY8bQk7EMxDIv1zUtTrqJ5zXCDCYYzQEjZ6m
         PY1nA5Ech5+zNXBz0XuAuNtUUd/kLTacVvFIKHexOsoDe2Jyo3iY6d8EAUfh5HFLhQSF
         XZNSr70y/PKdG8EETNF4hu4a2gcKo5nTVebZPqvTv80nhstdzYjK69SHJ2UBGBw0VeKm
         VP+BfGnEi+jzTw23Duf0krzzezAUl3o+ARfPunaU6pAEFIwzmoLAszjxvpxaDoXlF74A
         /Wv8z5s2BdubUwIN395R7wih82Om9KIciqPPqWr1D+UUawvBCt2NlI4CCiztAQ/Xy30t
         O72A==
X-Gm-Message-State: AB4q+uHRIDtLzV8D89ZGGC4ewkHfTU7ry/JKIfZzn1HHIfLZI0HXIwVJ
	XSz6zqngfM33SdaPst9JDgSnweQrIxggHA1DleaWf8BbWXPyrKtig3lPWy5SZQ==
X-Gm-Gg: AZFdTZeCZJQ+Ztps0MJZLID9tAFZ8QCsHilL0Tj1BcV76hTA8A6QiyYRrLA+Uq4wRAl
	fqzSk7NrxkmPv44a7Z9BNFKUai6T33flBvHn+hVL0ngfOrao8N3uO/Dsra64GMBa1YTdr/ekDid
	tlksltLT5s4xTHJzoFDyVWQswn2UMIfWOt2WkwmSP1+l9S/IugUbkZSr2M+l+m7+QjmwXIZrSH7
	SenHCrPzquNmVs71fhmKo1l3dsZU+hLVomrCt6Lp9eHEF4CX+3Yu4T1Jqbf9bWH0wsIm/WR0fEG
	xAXu96UgkdTgBNtsuja0yiawssJNScXNO282etVXnfaVMN1zHnxpU0PmW8mHWqoPUFx085FH1o2
	O+mBlXFibKbVqWJkajr+RmSHat3KrPSI7HDr/AUwy39ctv8xEuv2ggnSGDFrEFEpevXu8f7sOJj
	Lfsydsytov0AtPwRI7EhRfE/n5fUqzyHyZapUIzzqn+Q6ixg6MbfecR4OQ6DoxwbEIHFcJGSk1/
	5TrtSYiwJMsw551xBfVef4AgkYd06sWR2n0SieUhLi+DbtYjQAvKMm2846nIZTpRxLZETf4eS3w
	ze7LmCdh
X-Received: by 2002:ac8:5fd4:0:b0:560:7d48:a579 with SMTP id d75a77b69052e-5608c93bb80mr74035441cf.10.1797964320622;
        Tue, 22 Dec 2026 10:32:00 -0800 (PST)
Received: from [172.17.0.2] ([48.217.182.61])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm96491181cf.0.2026.12.22.10.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:32:00 -0800 (PST)
Message-ID: <6b2ac220.e9a23c7b.185541.54ae@mx.google.com>
Date: Tue, 22 Dec 2026 10:32:00 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7221693061127086190=="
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
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: Bluetooth: PA: Periodic advertising sockets
In-Reply-To: <20261222140718.653612-2-rolandschober1968@gmail.com>
References: <20261222140718.653612-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7221693061127086190==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1251353/

---Test result---

Test Summary:
CheckPatch                    FAIL      7.35 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      2.20 seconds
SubjectPrefix                 PASS      0.87 seconds
BuildKernel                   PASS      20.38 seconds
CheckAllWarning               PASS      23.66 seconds
CheckSparse                   WARNING   25.50 seconds
BuildKernel32                 PASS      20.64 seconds
CheckKernelLLVM               PASS      20.26 seconds
TestRunnerSetup               PASS      476.01 seconds
TestRunner_l2cap-tester       PASS      15.87 seconds
TestRunner_iso-tester         PASS      13.32 seconds
TestRunner_bnep-tester        PASS      2.91 seconds
TestRunner_mgmt-tester        FAIL      84.57 seconds
TestRunner_rfcomm-tester      PASS      4.20 seconds
TestRunner_sco-tester         PASS      5.16 seconds
TestRunner_ioctl-tester       PASS      4.30 seconds
TestRunner_mesh-tester        PASS      4.17 seconds
TestRunner_smp-tester         PASS      4.12 seconds
TestRunner_userchan-tester    PASS      2.96 seconds
TestRunner_6lowpan-tester     PASS      4.13 seconds
IncrementalBuild              PASS      75.35 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,1/7] Bluetooth: hci_sync: Disable PA before removing an advertising set
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#145: 
[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

WARNING: Non-standard signature: Assisted-by:
#148: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#148: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 2 warnings, 0 checks, 55 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15119288.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,2/7] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15119289.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,3/7] Bluetooth: Allow an advertising PA_LINK without ISO buffers
WARNING: Non-standard signature: Assisted-by:
#144: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#144: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 30 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15119290.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,4/7] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#174: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#174: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#271: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 880 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15119292.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,5/7] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#146: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#146: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 75 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15119291.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,6/7] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#134: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#134: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 107 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15119293.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,7/7] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#155: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#155: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 428 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15119294.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: TestRunner_mgmt-tester - FAIL
Desc: Run mgmt-tester with test-runner
Output:
Total: 531, Passed: 529 (99.6%), Failed: 2, Not Run: 0

Failed Test Cases
Read Exp Feature - Success                           Failed       0.016 seconds
Read Exp Feature - Success (Index None)              Failed       0.015 seconds


https://github.com/bluez/bluetooth-next/pull/1431

---
Regards,
Linux Bluetooth


--===============7221693061127086190==--
