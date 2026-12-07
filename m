Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662500;
	b=dtX0fXEzH8cPCv5VugnPPP5YuAUbbfqA1gLdSNzfiuuaypAAUqFIXEit86knPDUrDhuJ
	 0jLkl2zArCUdNVVDBPfC+ybog7ZpwU4EwUI5uqrNec2KvMDYYk58tq3r9rUJROIN7yVDb
	 LnoeAYmqA0++2mLptx+fG3hV6omLIaS8w1rnMjLMRAIRmAQkk9kO9z4BifGAYu+MVcOFy
	 BMlQoXTyq736opVxzoFeyjx4+l0ab/PcP7Q9A+5p7aALfxLtqC4QWd8S0nqFKKHv5J+Z0
	 QDz9uwvFpi9LR+FOMHvfJlkEzy6v7G1ss+xckJL+ibG64f64myQn3PN6uogxW9JFZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=GSJUwnDIeU2nvEqr22/9lWgWsoBcyeXEa0liYO07KK8=;
	b=Gdli1Szc04BsHlUdzhxQGUXnTiN2haAk0If/8N9omvgu0l5/IeLcs4/tv7mJEl2CA202
	 crgH/nShq/rM2jcIwqlaX9PHxJrjc/BBDelAgqy8T8YCOHGHjirz88DxUMf83fhTwKByc
	 bgR0mz/J95MOMzRslq4CO78TpdyBOkg0R2DWirHaDIBdIDDWiI6ITR+eMYckts2OOGixb
	 RAkIh02VRw2HIV8US1dJsKbC/aQH+Tht5y8HcM3jWXdJA90xN1Fvtw9Sj9Uf2Mtz/pfe8
	 OSsDXrTfYij/cYrFvDFNaN9feiv2b4wrs5fWas9/3QYOf17QSHgYP5cjchPN1aj/YlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMQmJrrg;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654FF606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMQmJrrg
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1922484a12.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 08:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662499; x=1797267299; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GSJUwnDIeU2nvEqr22/9lWgWsoBcyeXEa0liYO07KK8=;
        b=EMQmJrrgfGgtlz6oP+zIA/R6FhmFzWnYtF8L7hGdxtuPO0d70SMVze51DCAP88C6FQ
         g2qazc/ANdbrGpsEtoWCOICsv7VwIOAX3peOUFwSGRRYSRGoEVlNlNr4kc3/Q876FVzL
         LYywqHXu4UHcqP+rGZPrblTQ5UfCZNjpafCZZ2v/KXctPx9nmB2z9MQ7QawLxtba7ruR
         Qyvfa+SGANVe6nAVviIHpqvfvVYohAFDHCPuB98QmfAA7LgR5wnfcSf4pnx85SKzIxX9
         nd9s7LWbIbtcmAV4JC6BFwZcnh7ZNEyD/i0U/2CiArBGGafLDQvtjmPq+SJ/+Tb/JwVJ
         sJ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662499; x=1797267299;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GSJUwnDIeU2nvEqr22/9lWgWsoBcyeXEa0liYO07KK8=;
        b=F1QE1pvMto0HgMz7PK9mvh+T0iYu7mHJ+ukGGiJOO6t4gnYbxPpVL827PPTQ9jhhcE
         DJ+tLbXSx/oAn6hCZA+xjmSyUaZTxrXxW4SWXtcx+KJLE4j7ZAQF2VIWVarY7s18zYtV
         XrSgSSW0naUfqTYJhYScYYaVllmsMi7zDnyPbK1Ilg2a2/40rddGVdRI6RfWsu5ynUVr
         /ItBjQU6zTKOwSAaNbVeqg5FT5G5hi5LRzMKtDxSIYV4cPIDGwoUpn1QETxP/C+w73F/
         E1ZgPVPxBst5Ypzj6BbSSGfC5mWpAc1sJJOaRQ1wvqmHb90e9PQAnqtU96JpYrpAHJZV
         rtmw==
X-Gm-Message-State: APuU4Z98uXC9whG7nli8jlyybFcg6SfTKwG3sW9tQuZkndlzUNo55QzS
	hUhET8Q1vTsrqipRR2sUmYqK2B+2J5G9RAZbkalFyA3t8vDtGovB7NiIHu/3UA==
X-Gm-Gg: AZFdTZc17IK+FMnGIwZK8F2Y+TADEDfO4NNgd3WofnoqGZ0wwnTVYpAC8IuzJp5bocM
	oKibtElJBo8qsHy2Yov7SKw0w4XVzhBn3GyFBAEpa1aESuCfUT5XBVP4HwPwhiUxpqOg5GPT9Q9
	y2wKOvzSbOD62iXXxqDMVLZGwFnOQ7ll4TpW+zbGG9N87t7WguQYa8S6XXw7L9S0uCz7QFnbkDM
	3eACLg1hiNQQJNKugZs/o0OGwtbwi3unDrtAHVHpCHO6sSDpkBC74mmliLkHVwL33x+xmOZfEze
	Yl35GdLBAqndCbxByqTl47UpKCtw77Egc1xD+jov9/l7QRAwQuJZN5sSedeEqeU2w00N53Pox0D
	eUDG/I8UySfBe6h/0SGQKFt8RuGlHW7JaZPTiX1L0f1/LRqynL9rpZ1NmaGeTfZSw2e7FLGj7qy
	B83idcf8nQR0C/Hj22NWJSSzymv+yOd0tzl0yUkGzMxXl+IxjK8mC8s6YOrcRNuRbdmjmjb/GrR
	74UJxuDAXoK4SfWZsuuNwumung6CkAMMdxnwpBEOuojFVntyjTMPw3LK4FzNBshgkTCY3bBvxmZ
	USQ3Wu66ZhCrUXvI6dRrFmO83PTVKhC7MQZ4YObA
X-Received: by 2002:a05:6a21:1014:b0:3f8:f0b1:e7c0 with SMTP id adf61e73a8af0-41562a19dd2mr11497575637.59.1796662499210;
        Mon, 07 Dec 2026 08:54:59 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-162.us-west-2.compute.amazonaws.com. [3.42.157.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235643e6sm5586681a12.5.2026.12.07.08.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:54:58 -0800 (PST)
Message-ID: <6b16e4e2.3b75116a.208bd1.4b2c@mx.google.com>
Date: Mon, 07 Dec 2026 08:54:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8928067500975502986=="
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
In-Reply-To: <20261207141011.388219-2-rolandschober1968@gmail.com>
References: <20261207141011.388219-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8928067500975502986==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1234437/

---Test result---

Test Summary:
CheckPatch                    FAIL      5.61 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.88 seconds
SubjectPrefix                 PASS      0.23 seconds
BuildKernel                   PASS      20.36 seconds
CheckAllWarning               PASS      23.60 seconds
CheckSparse                   WARNING   25.16 seconds
BuildKernel32                 PASS      20.75 seconds
CheckKernelLLVM               PASS      22.52 seconds
TestRunnerSetup               PASS      485.47 seconds
TestRunner_l2cap-tester       PASS      14.27 seconds
TestRunner_iso-tester         PASS      15.75 seconds
TestRunner_bnep-tester        PASS      3.13 seconds
TestRunner_mgmt-tester        PASS      84.76 seconds
TestRunner_rfcomm-tester      PASS      4.40 seconds
TestRunner_sco-tester         PASS      5.42 seconds
TestRunner_ioctl-tester       PASS      4.50 seconds
TestRunner_mesh-tester        PASS      4.39 seconds
TestRunner_smp-tester         PASS      4.28 seconds
TestRunner_userchan-tester    PASS      3.19 seconds
TestRunner_6lowpan-tester     PASS      4.35 seconds
IncrementalBuild              PASS      83.00 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v3,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#132: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#132: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15062275.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,2/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
WARNING: Non-standard signature: Assisted-by:
#161: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#161: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 138 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15062276.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,3/6] Bluetooth: hci_event: Keep a periodic instance after its timeout
WARNING: Non-standard signature: Assisted-by:
#146: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#146: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 83 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15062277.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,4/6] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#168: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#168: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 546 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15062278.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,5/6] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#137: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#137: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 227 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15062279.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,6/6] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#148: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#148: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 464 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15062280.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1306

---
Regards,
Linux Bluetooth


--===============8928067500975502986==--
