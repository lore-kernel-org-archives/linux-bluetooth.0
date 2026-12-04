Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350247;
	b=3hD2iyvZUfwBtF53eifGD6adJOJqDenaWz/nMdxE7Y+7jVlOLXZFQEEbzksn0Rl7SKle
	 P5mY4rCayRpg9rdw5owCXpfcYdEGNZUyVo8jlSsm6pG7NpFSNsfqdgRzvDYynUm0hQutM
	 sx2mv+ugfxkAqJj/2CFTpDJI+mxta2Dtn+ZhSwg5JI0lEWl/eUGzA0YyXDTlfqS3iC/4e
	 N55xUcmqBGahNap6XrX2Psnpwx75J7asYs+Iyo5SjDcVm3dmdXhh/JYnRrjqPStpuA8iW
	 sHQ9wFCssPPOul2nmeeu4/S+3JDRLd04vQJhicHcYiA+aMqu8DOItTBf+dVbyA1sXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4IRk3PoZeKYTVpnZy1cqZDu8+2TU8lDqJhIldaBnSMs=;
	b=LOfUJZspPNJcEJsb9XI+i5IkkFwhbSk8IY4oT3vTc9vPVUXiSEGGPxCSrrjv9m88Shjf
	 by7ykjvCTzsimWd+dCAQ7Vg4tlRhvJ9SPw9wVhroJ7IHR8LeMVfSo2+5WcccptYfy7/oE
	 3sArUAtNo41tzBMDS8AM58n6Xu0zIMO9VYJ7qHUmaLFkdy8bVjq1WCPVz9AtUVzpt/YR9
	 yF1Sg9cjNLoHt210Dqx1LpPlnO1vzkqqcstFBCZ0yLVs1VUXBrouQPV9uB6LXUbVlOAbF
	 QRo3tNcl4coLHxA87CMHgKJwGEVoJ2HE4sng2KCpCpqnyK4IDgpTIcLt9Z3+4/Dew9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjwjt9mV;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72F1606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjwjt9mV
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04e3bf46dso4594245ad.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350246; x=1796955046; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4IRk3PoZeKYTVpnZy1cqZDu8+2TU8lDqJhIldaBnSMs=;
        b=Cjwjt9mVoFAHS4qtNSk2OXR1/dun+TPov4+a1eyjJoz8zN4J3Kj7r78h4Ma5hIcRQS
         UbEjpDKLDYB2jCwUrRAX/KcZcR1uZhUUfWSRnuiCiPUuqkE+t0GwL3JyCOUQ39Q9ODHD
         yj6kzGfDvgNwo9zJ2ZG9arS7IwdKlvsoum0VAUZPc3gLdBB6hVzglcA0V9BUrnf1JMbB
         lhp/3RdU5TsmDjV8wuOVAIBWMjlMC1A63e+oxSnm7WyVIk548NaWhC6psTwfaUkGQpby
         w2XXcb+4mdO772a3EHmuCaFBU8V0l3ZpUhw11xAYmeYnoEYAksrjUEyidyhk+M4q8DHB
         AuKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350246; x=1796955046;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4IRk3PoZeKYTVpnZy1cqZDu8+2TU8lDqJhIldaBnSMs=;
        b=0OMhkTzh5vREGSfihJIYME0wDzz2MP1s7OaJnEjxzgTXwxA1J4DFp7q8QL6oeLx21d
         pm1G6xe9DqNQKH/M5BEvfZZKYJBL0wtyt8bjsOuw1txukTV7AYpiqi4FE/CvrOVtgEoB
         AMEPhckMIkLbJp90e4RnfIRF4So4X2Q6sMlvQ/NBIdJKMqKVEkC1kb5+JZ4dNrlO8Cmi
         xbm1YKq7LlT75uAKz/PtM+/3Bh8JyYUBkOBD6CHgcfWq/0kTtvmsTvDd4ICtkLoJ/D2V
         nbDxeq+/K/klUX38L+vDD3jIpAvK7hCM1GkWXaG4eKU5t91G2dKcT8wr9qeWuQIoTls8
         rSrw==
X-Gm-Message-State: APuU4Z/W3XSPFyo3bYWHoPIiPeMdzEYZFUUFmBFmiujaZrXppfixl5kV
	yN8yA5gWnuDQo9/veKW5wHNZxoWGSr+gGL+y7HU1J6qmUgyIP2Ijhli33DbXSw==
X-Gm-Gg: AZFdTZe4vO2zuFXL7JrGlLSv4Uh8onxbIn0nQWEIHEJ4OtVtgyC1ayk37h5wZWpqhJU
	BeWtAmA49OwbckAyM8OPmu99P2B91L6JkL3jVKN9++JOPm16NsHyGQhHIav/khdP2L/eKk3kyEV
	7pYdJJOHFTBCLu504FZC6fhJoIeSM2JW4o+8MC9p9lLVPenmlt1RwrVzVIL+/yRtO7RQkOIHtuV
	EQ9hGBNrNP/8yR2DMpm2y7BbkUBgyeX+ZI4SKGkbpRaWBXMe1tyBEyiBFo9Hn/XDUVNJpadSh3E
	Njie49zNAAmfhYMstm/cGvnfzXFmar5Crcd0jUJ/6r8dGEMBeRfzdVQP32u/gAdeDZvNRHwR4DJ
	pXt29cEHPEAbqQV/yVPzbx+l96x775yMnq9g/7QktVIUJQzGyQ3onSeGR+dPDtDaKMkxSsaaoJc
	b60BGAZEXc+J4RAjEkBndaIKgKE9/izKQ+zfCWjYMMdRwAbUvYQXenTxm32zoTxu1x1m2/qeX3l
	Y1YtV/X6DXiNfvdnO9hffcenkBxY6ohllPwxrjjYtRkwWz8CRD2VLU8yUqBVqjGmyY0mY6eXOAZ
	dgxIepQqfxYaJ/HWn6TIL6T6obJuDIrN33YuFidO
X-Received: by 2002:a17:90a:d607:b0:3b3:c930:35c7 with SMTP id 98e67ed59e1d1-3b5e0652c2bmr374780a91.27.1796350245882;
        Thu, 03 Dec 2026 18:10:45 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-132.us-west-2.compute.amazonaws.com. [3.42.157.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461bb5sm367540a12.1.2026.12.03.18.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:10:45 -0800 (PST)
Message-ID: <6b122125.7d38f491.3434b1.09f1@mx.google.com>
Date: Thu, 03 Dec 2026 18:10:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0018981091664638343=="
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
Subject: RE: [v1] Bluetooth: hci_event: Fix not emitting Device Connected event
In-Reply-To: <20261203205042.947891-1-luiz.dentz@gmail.com>
References: <20261203205042.947891-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0018981091664638343==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231101/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.54 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.15 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.70 seconds
CheckAllWarning               PASS      23.37 seconds
CheckSparse                   WARNING   24.70 seconds
BuildKernel32                 PASS      20.56 seconds
CheckKernelLLVM               PASS      21.79 seconds
TestRunnerSetup               PASS      480.44 seconds
TestRunner_l2cap-tester       PASS      14.12 seconds
TestRunner_iso-tester         PASS      13.64 seconds
TestRunner_bnep-tester        PASS      3.09 seconds
TestRunner_mgmt-tester        PASS      84.88 seconds
TestRunner_rfcomm-tester      PASS      4.35 seconds
TestRunner_sco-tester         PASS      5.35 seconds
TestRunner_ioctl-tester       PASS      4.44 seconds
TestRunner_mesh-tester        PASS      4.37 seconds
TestRunner_smp-tester         PASS      4.25 seconds
TestRunner_userchan-tester    PASS      3.14 seconds
TestRunner_6lowpan-tester     PASS      4.31 seconds
IncrementalBuild              PASS      18.90 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v1] Bluetooth: hci_event: Fix not emitting Device Connected event
WARNING: Non-standard signature: Assisted-by:
#136: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#136: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 60 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052137.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1284

---
Regards,
Linux Bluetooth


--===============0018981091664638343==--
