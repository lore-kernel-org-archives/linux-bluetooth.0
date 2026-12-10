Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880361;
	b=QwUXnxDUipwRj66OJnj2T58C8rzIROj8vPLAX02+sLgUJ99WuWYapOi18iVPz+dzmjQ8
	 F/epZNwyZjHrVx8lqR8OToqFfGGeob7Ummw9/QG4KivSzWbBwY8lr/OJG+SExZnFr/g2a
	 qPOwmRk3R5thJ7rTP6m6TXm945JntsuwtXD7Ctkldzj7x/pOdVFk1aDo70A6GzlToGjr+
	 ynIoCA79CcBSxxf28l8azgUCCRNVUDOmOHIUAKsx9IsmbHaEbTxzDcL3CnvGmPb5/8ct3
	 J5i4lAXqyn4LNrstbaCYEJHsmfdTjtm/w/PuB+qEzUxGPkzEKQm6wKOYanNG1xpFQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3jwWOvppIrAXXLLoEOmllNFFtKtcuThOE1KmOB2uMxQ=;
	b=MVFfiv67W0aUlGJIkU9TEXjFKV45TZ7Xgg66kR75F54zwFdvHiilsN/c4QI4CC9itvF2
	 /61zxB3nHTk9VEfmpJoZDi5csgjdJnckeXEDPkXsNG3x+FL/uDq7obO/6rHx+PRnCla6v
	 M6B1wONtKqy8UjUpKE8eoCjtUU+Okdu3AKxSMRl2WhqjYzyCFlp4hSEy4gAx43QEPkx+H
	 67OVl+wHiuzbSHB3JPRtjr8cBVxJnMT02o9C5oDCXMnTXcIBd6y1EaPNFJt+E3cy51Hd8
	 kU3DQT+YLHfQeSfhPC66js+vaWzxhWO+/UXkYy0ps4pSVTNqgVsCBHwXQRzhUdYUnfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqYb35M8;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF73606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 05:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqYb35M8
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86156cf8a7eso418124a34.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 21:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880360; x=1797485160; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3jwWOvppIrAXXLLoEOmllNFFtKtcuThOE1KmOB2uMxQ=;
        b=rqYb35M8kahDq7piKtzfvbO7eZfw8VsBbUuWjs7usBWiSidpLTNGRXnQNXK6sc8Tak
         WqLEmey2Sg+8i70MtjdvNKJD+BcyLksa+l+7zHeVhw6DR60M/HOhu4fhDGdbhXQatMjG
         AXGdX8EU8OnyhPnDR5YOVik3ha6Vxup1RumAedYDkuUBLMlKnLcbseG+CB1U7aSoDsoh
         ZfQM9gENKWbGYRYty65FTWBklADjm6LGr6nDrBq62D2vcejb6+vjtPiA/7UYJxLAFaV8
         ThBJuk37GQNp32r8cVOMGu4zy4nO8MuHemZ5l/oJhwSh/VRbGkWyz+mR1f51tKbslsue
         eeqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880360; x=1797485160;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3jwWOvppIrAXXLLoEOmllNFFtKtcuThOE1KmOB2uMxQ=;
        b=mKQLAl9qYR38B7n7E9XOon2kBQE6o/dUeWRwtMFvElXpjo9XVRosNem629G38hvymp
         0GHqBWcu5hzC6xyUeRZ4aSi5CK+eWClK5ek8I+E09+Lh8+HwifF58sAr+tB4/PZAK6I6
         rUirQFnrGhbFMVdGQk5IZH68eEroTCR2pK3+w14MyMYSFawrphA/3znjbJHBuatwr0gW
         YOeEKUywvJ3vsfi9wVt35G0gMEaO6MbFmD+YKy9HFtQoScqEunYzb+F4L5SzKV0Ill63
         u9iQGvkj8vfAvGyHoAab7yJGiCBNNuMv3tt7uQQ3yuu5NuRM4daL1l58bxCliRMoVhpu
         dSPw==
X-Gm-Message-State: APuU4Z/MO9bhDwMJEyxBoBp6wRB0zAhUPeZ0JkbCPW3gXPlhL3VKraaS
	WTxvhrLwo+R+JXCPLnqfgpHRHTK/WberOcQZH1DpTw2JTsZJvyewyz1BHQ7djw==
X-Gm-Gg: AZFdTZejJFunuplBSfRqgW+Eg/2iDVTDwDcXaFOu4bQIcYn5S/j20S1bFb5G9eph4cj
	hAuXjKOAKIb3OGTLcxjUgtBr/wgg5okBJz98fBp2Evcrcrg62TLJidk36lOWC/AiI57+DlDBbmN
	xYCtmVBPlHKR19wFD3zJ+Z44+CimaGcguLqz96yVgAxq3nQOwJ8PaHr9O+h5Xl4zKl6wqZmz+o7
	zBuV4QEdL1km9y4buuKsolgZUAxcFtKcI9KpCZRl03UW3cW9FHZBfmbeXniCvOt2+goHz5XBet2
	Q21FcDRpsWtcil1TN9PICr6R77jsDVC4Rd6SOTPKaziH2p3Bu+57JzYMk+5rw2UTDddfShPCrNv
	6VtprNq37pqfnbJOmphqwO1xUxt3V9Box7opI3YjhX3WNxCYsXanV88c6XVI4B+BOYHCw4GSBqo
	VJUTfEEpzHUuO4QCgIp0Ux7WISnsdCmxjJ5qPmDbDUc2vPucFmU81+CcT+pTH25dAvTVsKJkKie
	igstFGB0w4ThX6CIhnJogax5Gq2c+LfOcVk8Cl6e63LSgqMgbKLZipbzNN0OI7eF+hUcIeeIE4g
	DmitsfuLyQ==
X-Received: by 2002:a05:6830:4410:b0:862:a575:22c1 with SMTP id 46e09a7af769-8644c1faf89mr1409548a34.22.1796880359720;
        Wed, 09 Dec 2026 21:25:59 -0800 (PST)
Received: from [172.17.0.2] ([20.118.246.145])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d951cd3sm4672974a34.9.2026.12.09.21.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:25:59 -0800 (PST)
Message-ID: <6b1a37e7.be725b5d.331dd6.7af7@mx.google.com>
Date: Wed, 09 Dec 2026 21:25:59 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3920426275330591454=="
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
Subject: RE: Bluetooth: Fix discoverable timeout and broadcast sink QoS
In-Reply-To: <20261209205805.3324074-2-luiz.dentz@gmail.com>
References: <20261209205805.3324074-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3920426275330591454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237521/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.68 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.74 seconds
SubjectPrefix                 PASS      0.28 seconds
BuildKernel                   PASS      18.57 seconds
CheckAllWarning               PASS      20.77 seconds
CheckSparse                   WARNING   23.31 seconds
BuildKernel32                 PASS      19.43 seconds
CheckKernelLLVM               PASS      20.16 seconds
TestRunnerSetup               PASS      455.71 seconds
TestRunner_l2cap-tester       PASS      15.42 seconds
TestRunner_iso-tester         PASS      14.67 seconds
TestRunner_bnep-tester        PASS      2.76 seconds
TestRunner_mgmt-tester        PASS      82.76 seconds
TestRunner_rfcomm-tester      PASS      4.03 seconds
TestRunner_sco-tester         PASS      4.98 seconds
TestRunner_ioctl-tester       PASS      4.06 seconds
TestRunner_mesh-tester        PASS      4.01 seconds
TestRunner_smp-tester         PASS      3.90 seconds
TestRunner_userchan-tester    PASS      2.80 seconds
TestRunner_6lowpan-tester     PASS      3.95 seconds
IncrementalBuild              PASS      21.70 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2,1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#131: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 19 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072683.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v2,2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
WARNING: Non-standard signature: Assisted-by:
#132: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#132: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 16 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072684.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v2,3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
WARNING: Non-standard signature: Assisted-by:
#132: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#132: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 78 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072685.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1329

---
Regards,
Linux Bluetooth


--===============3920426275330591454==--
