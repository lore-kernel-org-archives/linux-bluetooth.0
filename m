Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749594;
	b=QTW1lZ0Rfh0VTQKv0khMHoqCxUo+D9QxTJpMVD4hB49IcQZXNdJWPTHqw6GUTgRIiZPa
	 TRYRy/3x8869GjFbIt0BdZgca+OicV/c7etjJQksI2JcA6St935CwtK5G5LkqHDn3Rooh
	 bd5bXmX7656VYa6nUrzX4edgU+r3EdmAjOsEePObT5Sq3Qy0+l5FAVCuYr3qMciSlGHJx
	 +DL5QWfro5LzgfcZnrkVxQkCzxkVYWBvUkCIbAX1IS2J8KXkqLz0w97/b+sIMG+0zC2UF
	 Q2eReWSgyMo+R9ragr28MCtteiuvN/0KXRL0TAoBiQzBMCrrZJYnfvCSCtqt/CCWPEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=IKLu1kaUPbGEI7tmwtLrdwQRH7v/8oQmnom7/avMd18=;
	b=gWsoXNMnB/jjaXtf0uG3bjVYSVWYU6nGbc7A05NmmFlM+yknHZXkkGYmiLKHJoZUsVfv
	 qJPqWXSNXk7l3NxOzxUUGhPBjI6FhuGu9NY7VckKERMaiC2RZiMp0B7KGtL6+2G4BKvM1
	 uo8qQzc3jqClXlmZBnCqxLzOeEqMr+LLtSCJESrsJDTA0Fy7/FApS1460IHzkXCUCS5T2
	 9LWA2BI3sbuJnWO1/2ma6lw4asFEZ2mk1OJdJVSrXliypxcUtxRrCB4LegoQvGqYvMTJa
	 8VvmQKcqKxtvNweL9viJsoLKUwNwhc4LTu/WY+7jMNL6OBjugIKuUU1FlowWE7CmvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxB41lqi;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28C5606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxB41lqi
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db2031924dso577044137.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749593; x=1797354393; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IKLu1kaUPbGEI7tmwtLrdwQRH7v/8oQmnom7/avMd18=;
        b=AxB41lqi4bXEPAypsz6dxa8ASkb9bfqyY/VAAcPpcAFl39I5myEfF1WL2BZfKyp6a1
         S/yuZExDyEUKfnqodDkqsNIG4aHCQT5bFQYErXOdrL/DFiI67yFCLkXBiThHNd5g5Nso
         pDs2VQ+PijbPFwRmoEYvb7V5gxm6s+PeD+isQcBeMybidE9w8oSaL9Z9Iv3kXBlQxVBK
         +1IArkpwpZAThWm9zcfX8AiRQp6L9UWIAcscPJNUd58xnAKQrg09P84qRdVG8jBHwdZ5
         giBhkWQIjt556NUGrxML9+6mk6g6oEvoAF7n419K3RLErkl8j652U64mOZisMAcOtwGX
         IAVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749593; x=1797354393;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IKLu1kaUPbGEI7tmwtLrdwQRH7v/8oQmnom7/avMd18=;
        b=ItMF4XyUAbOATHGIhv+Ni0mpzgRhaWu/o0jNPe3n79pdRD2uVjC7o72LbF1uPdqSqK
         Y9xY0nxQyLPEeBJeO8Z27dKhQ57l6fHda+xo/4d+56tjIiMMMdH4ZxKUXcrDcMgO8Gj7
         qANLSAe3fB5Iztn01itgF5inBQCYQKf9F1sX7/GOUHbgFUTKByfMSHIUSvhWJ/cCNe+L
         AIP2XomOoJhAAHBWWOJwBlBTQHIf71b97NYlQ4StilkkDmG2GiGiiOfzyKx/88pos535
         MpYOyjBDsblKMyrchjH5NT6R+xn7BoCdNX1cvnjItQ3r2HQrFai6Nan28OmOXlX1HGom
         r+1w==
X-Gm-Message-State: AB4q+uFGpOEWmJVesOI0kXJUSzgSUBV9hWd7ldGAeekEyX0h9MsH8dP3
	tTSpLL9n/14vrh2NUWi9yfLZdQI6sdY/Aef02WoZPJG5SQ7shxS1Oa96UDM1EQ==
X-Gm-Gg: AZFdTZfBJtscKFRX9aAWC6lA2QirBPzkgPJw8b8hCAOB+0tGaE9/OoQ0oh9d0VpTQJc
	Xy8EpK6Wao+5D8li7Smgo8hsQbxkt4BwSGE6o378hhOkMNKouWHr6VtEHkdcqVojnhrKTd6i41s
	/Ig9NEMvTJetwb0Wl74M1MC5UnHuNlw4S8YVG65ETVwWaLDW4kMhtmiyeeUdugKUogVlF+MtBy3
	ZV7uKe7/OnICmNwCe6JLirtitl/Nlw7xhj353YG3ABeYNw2sZK1/v+fo2hrpt4e/a3QBkF/ZJoH
	wMWqXy/tyPZmk4TprfALIPkr2nhbEQPTlGZMIGTb7HF1bKweoi1cAHjO93VdoJ07odG78jscAyM
	rajoqSKzhu/p1JZjcwbkg0vzHknMoiWy9KuALLNfaFU2lfaJcndoFnASvyzX6RP0EmkJ+JuctSJ
	JfvjvGoa1CwlaTf9CVgdlnBiKULL2UQhk35M527GWOJIG3q3+XErucv3lEAYdrdAIo7FZrH4fAv
	O5+K2SL+msBqgjxJibkfgChJ7FzyXGVBJDly60/uI3cFxjMSOddTRHxjrzPmRji
X-Received: by 2002:a05:6102:54a0:b0:7cc:94e0:ad23 with SMTP id ada2fe7eead31-7daec8d5480mr13816049137.31.1796749592789;
        Tue, 08 Dec 2026 09:06:32 -0800 (PST)
Received: from [172.17.0.2] ([128.85.146.171])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c2f30abcsm91586d6.0.2026.12.08.09.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:06:32 -0800 (PST)
Message-ID: <6b183918.2a8138a3.2acba5.1eaf@mx.google.com>
Date: Tue, 08 Dec 2026 09:06:32 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4356228029328602351=="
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
Subject: RE: Bluetooth: Periodic advertising and PAwR over MGMT
In-Reply-To: <20261208131301.362874-2-rolandschober1968@gmail.com>
References: <20261208131301.362874-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4356228029328602351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235682/

---Test result---

Test Summary:
CheckPatch                    FAIL      8.83 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      2.29 seconds
SubjectPrefix                 PASS      0.84 seconds
BuildKernel                   PASS      25.79 seconds
CheckAllWarning               PASS      29.53 seconds
CheckSparse                   WARNING   33.23 seconds
BuildKernel32                 PASS      26.52 seconds
CheckKernelLLVM               PASS      26.34 seconds
TestRunnerSetup               PASS      585.85 seconds
TestRunner_l2cap-tester       PASS      15.54 seconds
TestRunner_iso-tester         PASS      11.77 seconds
TestRunner_bnep-tester        PASS      2.95 seconds
TestRunner_mgmt-tester        PASS      85.83 seconds
TestRunner_rfcomm-tester      PASS      4.20 seconds
TestRunner_sco-tester         PASS      5.26 seconds
TestRunner_ioctl-tester       PASS      4.36 seconds
TestRunner_mesh-tester        PASS      4.35 seconds
TestRunner_smp-tester         PASS      4.09 seconds
TestRunner_userchan-tester    PASS      2.99 seconds
TestRunner_6lowpan-tester     PASS      4.18 seconds
IncrementalBuild              PASS      105.75 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v4,1/7] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#131: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066738.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,2/7] Bluetooth: hci_sync: Disable PA before removing an advertising set
WARNING: Non-standard signature: Assisted-by:
#165: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#165: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 160 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066739.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,3/7] Bluetooth: hci_event: Keep a periodic instance after its timeout
WARNING: Non-standard signature: Assisted-by:
#155: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#155: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 154 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066740.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,4/7] Bluetooth: MGMT: End an advertising command for its instance only
WARNING: Non-standard signature: Assisted-by:
#136: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#136: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 48 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066741.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,5/7] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#185: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#185: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 697 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066743.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,6/7] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#142: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#142: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 235 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066742.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,7/7] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#157: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#157: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 553 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066744.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1318

---
Regards,
Linux Bluetooth


--===============4356228029328602351==--
