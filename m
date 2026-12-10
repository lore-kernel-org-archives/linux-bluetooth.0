Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936663;
	b=amr++N2OqzrvC+O2EkfpT9LnqYVOhgSCCYoZEcN+ROjNTPVCYe+8SozAUoPXNPpGgAQp
	 aQNR/fBK5tZswRiCJ9TK1Oa5XHv3QlzJVu56yy0gycXf3JpVGAAiKW0Uds/yQuui6CStH
	 nktD2YbcO3GuTzcoTbLCmWFbrtGwEuq21SUECTnmZod3y9hn/4n3tfOg+U1TsD6r06R2Z
	 vCaaPNKVLV3wzc2G5bLltxdakf+Z+FiJVXmOj8I4QxRALrVHSCItALnQt/ev97kptOatR
	 DEKkx4BaJ/+kiir5wJCI23UQujv2Ibl5u9H70kcLdyMEzrrVa3BOBpOdKijuulQVE3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=IJNdTv8JhQvIbSZFIIjJ4PjSRxfqB2hODqtEPA30qO8=;
	b=nNr0AIAI62hDJBjPxmM2JN1/BJhJJgjnE3157/9biGzHpqKbEDCLhtpjjgv1pEEfrslD
	 UYqWkoUgYW+52cw74FpGXRdKcUyiox6HhnJqPjL8E/rFOFGXwozLDyf6zfBrqM3BuiWCt
	 6MrPsUeAuk0P/d++JYhX/vYuNUnW7mb5/gMWZ76MPxV3d2LGVims9sWtXf3yfDNe680/9
	 M1H/8y1qQfkgD6IWs+Sn66nPT5nH/FQTF2UYsjKCoTodzLbeLV4aODIJhZNV6MnvMvlDJ
	 3SXYxghkjwKPvaERjOg5Lfz2Ua4rbu1j2EubJYp3SiVEWUOc5rvt/1gmAVgeWl46KXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jro1Dfw2;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C791606A680
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C791606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jro1Dfw2
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-451a49abd8aso100953fac.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936662; x=1797541462; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IJNdTv8JhQvIbSZFIIjJ4PjSRxfqB2hODqtEPA30qO8=;
        b=jro1Dfw2+2z9gc8Od/GvZ9WccAPA0lNof4CYiSetW3pDvMhxIYxr1U6rNn80ELwiQN
         IgGrAuCkytsTt8pyOMCbGvGLjoDdwWdtNwSKOsNqWN7OeOZge5u9t1j0hiBFkm70w8Fb
         I5dXAzc5K2jd/zOHkI/2/6JHBDkpMcd3vJ/1qZRdpFNLByUkihocEUqh5WsOYJHF+VBP
         A9uUPk02Eqw9KuhtkRd9OLqqDLz5hTL8bA9JQDCwu4YWT9OMr+QYnq6uLQNzBvZzRCwX
         67lu8ZrSq87JPkuoTp0VLwSAqKUO57PuMg3afWIU6K5i4Po5MdDXwoBj2XVdVOF1apH8
         y9xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936662; x=1797541462;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IJNdTv8JhQvIbSZFIIjJ4PjSRxfqB2hODqtEPA30qO8=;
        b=I4q72hFvLvKlYy41fkQIhL4hy1r7NiTDhorkrrjhgOgrVHMb6tgNwg7PTMAT5BEksO
         RVxKKfEnrL4fjnZgxoBEy3mXFa1vF9+BFLHoJwGbBZXbEh8BraRq+2GKg1nw7+fjlZ5+
         MNbS7IS/cchqul8LLHe1K4kjsBHY5sLsTbW1MjuG+/zefQovaXUWIhb8rGFgQwepeg5w
         IdGEqdrfZvymrQbhJ2o0/jem8hXtIww55jhWPiCv0SkeMQ+3p62rD6oeyeLoy6hQcdSM
         zZfEV2cC2Kr8/2R6aLxzMpPkBQBmjJOBBIQFU2zvc985IFA1KjMVyr3K8Q5tUK9SeM5U
         0xSQ==
X-Gm-Message-State: APuU4Z+sLj+l9CT8Cceq+6yBX0rz48pQW4iGRlgaRZr36FdfzoCV4Gf4
	O68YlQTVkK5ausz0T+iHMCT3xPAjUDHumhjNNzDtYClEbmfSd0P/SzbZGuPGMg==
X-Gm-Gg: AZFdTZeAcEd+l5IS40oldBdpuIqlb02He5/S9N3f7eEgb6POZmDoubMdpMPsV0w4CHY
	U2Axyf1owRUkimTppS4LQeNDDIi2ZEu+P3hMuB6wbIov8EKj9wAuKEZOikHd9UVxqCS2ZKv3X26
	b66DYqBeS0yYna2O6bPkzCnmJJZKqV2fY8CuwxUJvwIy98tRv7H1V8L32aHvDI5i8bgt9PjgbN2
	/DmLd2aMOvyFjKcd3CurkA5E4VkT0Js2fUF1NO3CPs7ez7wI4OfZpudu942kNhDbPV1FOWi3c2X
	+1bWyICwq73gUzPjvd9MMkhTcX273qy4XVIwpe2NheT2s+EPMZiM95hcVYX6D6VsNl4SvociKwK
	zsIv1HFYgdkObDhDlSxYAPR61wvtCgpD3cR1J22Uystch0f9S06xWIzL2E1uI65ne1NCZPJUiK9
	yhKqSclNa4b3uXBzSvevLOE+JMOqttZ0iuf+iR45N8XEv9A0RLzgKxjBUt+OrkUE0Syxy3E1/B6
	GElXzYKFGXHb1zMq2v5sWwSx2QBhr1ThZblmcklhhZ/Fpip8KIRelUt7p7CCchJLz1doHIjw7wl
	ymivDkvM/Q==
X-Received: by 2002:a05:6808:50aa:b0:53c:156b:a16d with SMTP id 5614622812f47-57fc626d82cmr759872b6e.56.1796936662229;
        Thu, 10 Dec 2026 13:04:22 -0800 (PST)
Received: from [172.17.0.2] ([40.80.212.245])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc9410057sm63214b6e.6.2026.12.10.13.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:04:21 -0800 (PST)
Message-ID: <6b1b13d5.a8342903.b7783.d8f8@mx.google.com>
Date: Thu, 10 Dec 2026 13:04:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2404455201438445333=="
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
In-Reply-To: <20261210171554.995660-2-rolandschober1968@gmail.com>
References: <20261210171554.995660-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2404455201438445333==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238883/

---Test result---

Test Summary:
CheckPatch                    FAIL      5.60 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      1.22 seconds
SubjectPrefix                 PASS      0.44 seconds
BuildKernel                   PASS      20.39 seconds
CheckAllWarning               PASS      23.54 seconds
CheckSparse                   WARNING   25.19 seconds
BuildKernel32                 PASS      20.19 seconds
CheckKernelLLVM               PASS      20.85 seconds
TestRunnerSetup               PASS      453.23 seconds
TestRunner_l2cap-tester       PASS      15.63 seconds
TestRunner_iso-tester         PASS      10.97 seconds
TestRunner_bnep-tester        PASS      2.86 seconds
TestRunner_mgmt-tester        PASS      84.53 seconds
TestRunner_rfcomm-tester      PASS      4.14 seconds
TestRunner_sco-tester         PASS      4.99 seconds
TestRunner_ioctl-tester       PASS      4.30 seconds
TestRunner_mesh-tester        PASS      4.37 seconds
TestRunner_smp-tester         PASS      4.07 seconds
TestRunner_userchan-tester    PASS      3.12 seconds
TestRunner_6lowpan-tester     PASS      4.18 seconds
IncrementalBuild              PASS      58.22 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v17,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#131: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076457.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v17,2/5] Bluetooth: MGMT: End an advertising command for its instance only
WARNING: Non-standard signature: Assisted-by:
#136: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#136: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 48 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076458.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v17,3/5] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#252: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#252: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 1149 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076460.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v17,4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#143: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#143: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 240 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076459.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v17,5/5] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#154: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#154: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 471 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076461.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RFC,v17,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions

1: T1 Title exceeds max length (81>80): "[RFC,v17,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1338

---
Regards,
Linux Bluetooth


--===============2404455201438445333==--
