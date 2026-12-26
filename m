Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306326;
	b=EyVYp0wGq76F+P6Fxd56HM/4Q46hJpEvh+VWHq+ZbVdBGHmlAqHG3HoY4BCTir2QHpPu
	 TqGuDBS+n5eVAXlXfBKghTFTn2kOUtnM4CCkBOv9QEQB4pMAWne3msm9mVqDV2Q1RIUdW
	 7W9h8XRZayEjUp/qYGT9qPrm7XuP5Fhv3boxHOT9ruPSHWEvOhMCRPEeFS7TdBvoj3AdS
	 UZdG1zQDJgIJjVUsd+FoYQ9NW0zGdwz7iP7vudeoLLgBZ4DgzZPkN6BK9M8K+hnULldUw
	 ZP5hUfC/do2eJFir+xsb6oAOtUFWXOHfZe7UARV2kwp5obzwuvMry/R9innFQmgPvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8sH6MWEixlvBZqB7wBvrYnR5dzbjG17Lm5Sgmdchk0Y=;
	b=pjwetsLujX0nnibWccV+bwVhG7V+NeH3gMJre8tBJa3vFDYvEY0hHKxcZv/fNmdZaXM1
	 mtrNSwUwrMYXFe1Rva6XBOCNwx29S1m84yCTk0dZ93Hbu85BszF4FAVoaT9gqXqaHtow9
	 Kn1m8D1gfxdJBReCSI8qzX0yh9HqYcVJ70ewgwRjxF1E6Wm60xPr2f9GiSTvG3+ACpq8C
	 iJnb9RiiB8JqVrMHmn7W07Y35J9cuUuXAS/8eEHoKrTeVAWiqiCywFDsnFwNphg3MftGw
	 GHCbjbUgON32vcrh9hyear7QPMsiEsMNMHwp0QaMXwQO6sRjnOALr15qH8f+Z7p+IJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmtolNtg;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55776606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 17:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55776606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmtolNtg
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952643d2dffso570020085a.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 09:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798306325; x=1798911125; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8sH6MWEixlvBZqB7wBvrYnR5dzbjG17Lm5Sgmdchk0Y=;
        b=lmtolNtgmGsOkuu8fZrhw+2e7DpIqwV1L28ql4wmRfFpnfEVPdu1gFJpEPj2JHHpiI
         cWOsIEAnaR4f+3dPMu9vkyiZ1ODu6hT7xweFYC7mUE9vAWs304i4QpMn/WVV5w5JQq76
         d0pLvwxiaciF4ukFdK5yr70cM3GG5Se2o8x7y5D/KaFbcCce8cVWiRXutkISqzi1+h+T
         X9xKBx1BKKeAxrSyF1AbBMESqckUd4LRfzrRiYL41iSW6N+3A36c4o8gFqbVD1O/hcE5
         VM22Nl86oKJsOJroBgS5I3Yyt+YrJVPhZaU5GKx5qMb25Ma8mIvPRKH27HEDTCi4YkSJ
         ZKaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798306325; x=1798911125;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8sH6MWEixlvBZqB7wBvrYnR5dzbjG17Lm5Sgmdchk0Y=;
        b=x9+MZzMWaQ5Oyw+fBgGg1frVu8ORHQrdbcBYhjXga/7KLXUL53+PMlkX0IuvY1T7jR
         AlyO7SZL/02lyZUBBUQhzkBw/TgaND8UIpIKhjBWtJHbHsIoLx2066nYNhX9K1Rw/Afz
         ZoHloKpHuGLLp8DQRmxST/JxDBUELg3zmAmxV8jnRVxvS15e55n2iSs9UFEUdWbYv+5G
         EZwGt7o+VbczIVibx5FU1Eyrm1y05RJGO76TdrJ5IPUEQeAUPfX4wc8cxnvWsHpojQD1
         S968G/2PjGso1vALQlml6zk6rgB+VPCjkcljJWcPRMQqe948O2gBbR0pSPFr19Si7mg8
         Ax/Q==
X-Gm-Message-State: AB4q+uG+pk4ktQ5nOZQGTc9O7Lj2IC9uvvEs03/Zn4WW5uB67XrrMngn
	apjjruFuz4z6zNFfZh2RvyPuXuQ/Tn/JBUiHGk2R7tVBLZ4D33Y3FzAyle2Fvg==
X-Gm-Gg: AZFdTZefbzdLo5DiuTkIjymu99MBuZu2CZ8dpa4IHKz6y6LP7jhNtE9340ztSoFfDax
	ekZjebtmO0PXgr2TjftUCzd3Kgf1BrN8E64kybem+ZHWK5AOJsuaQKtSIhDbLilZNPSckivK+0+
	p69m6ciyJq4pQUY7FI4g+25xLaUNlpvS9BqQokhfRjeho+S3ndqWiyCAyDppu24KrWnDI+sCPo9
	uU8/4aGz/+12BhefNdTgJPWIULkmdClCUz3OoFV+DIbwcEllLu7vAm+TA6IQqU1jRcAraSOdKcW
	zZ1x1cNFzWsHTyZcYd1YQ5QfEpJf/JZPzkqVp4PXo1PtjfVIU3Z0dTx47YuwAIlMrfi9fzq4AUd
	zKM7OA3NYtqoYyRDRrhD+RBYZEkzohVYBHPxRN/7UXoNSbPDfeXFxATRhw46guhR3UhkqtWymIT
	zpSDL4vw7E4B5zdBb5xqHmuoQgektLxgarAD+b3XN2lcndiflOeAtFXDNBq1wtsSlnol68/fIGn
	3EJ+JNYT2TCKSqkQ83ACjFj2APuTNJK2clM1IpzOMq73SeWw2Fm8rv0Ao8n/WSejHmw+/Td9Er/
	LdmzXqCVJ3WvJ1oQISfBtxUnlXoIIvzUvMddDpWEVIVNt3I4Yw==
X-Received: by 2002:a05:620a:3915:b0:946:44bf:9181 with SMTP id af79cd13be357-9562b554937mr3049140185a.21.1798306325141;
        Sat, 26 Dec 2026 09:32:05 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-71.compute-1.amazonaws.com. [3.41.210.71])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d568sm1753360385a.23.2026.12.26.09.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:32:04 -0800 (PST)
Message-ID: <6b2ffa14.4f144600.25d723.40f5@mx.google.com>
Date: Sat, 26 Dec 2026 09:32:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9172407812403959863=="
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
Subject: RE: [v3] Bluetooth: hci_sync: Fix missing random address of set 0x00
In-Reply-To: <20261226115635.2872663-1-rolandschober1968@gmail.com>
References: <20261226115635.2872663-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9172407812403959863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254228/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.91 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.28 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      20.99 seconds
CheckAllWarning               PASS      23.70 seconds
CheckSparse                   WARNING   25.03 seconds
BuildKernel32                 PASS      20.66 seconds
CheckKernelLLVM               PASS      22.41 seconds
TestRunnerSetup               PASS      478.71 seconds
TestRunner_l2cap-tester       PASS      14.35 seconds
TestRunner_iso-tester         PASS      11.78 seconds
TestRunner_bnep-tester        PASS      3.19 seconds
TestRunner_mgmt-tester        PASS      84.72 seconds
TestRunner_rfcomm-tester      PASS      4.46 seconds
TestRunner_sco-tester         PASS      5.45 seconds
TestRunner_ioctl-tester       PASS      4.50 seconds
TestRunner_mesh-tester        PASS      4.45 seconds
TestRunner_smp-tester         PASS      4.35 seconds
TestRunner_userchan-tester    PASS      3.21 seconds
TestRunner_6lowpan-tester     PASS      4.40 seconds
IncrementalBuild              PASS      18.96 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v3] Bluetooth: hci_sync: Fix missing random address of set 0x00
WARNING: Non-standard signature: Assisted-by:
#145: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#145: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 160 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15127240.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1452

---
Regards,
Linux Bluetooth


--===============9172407812403959863==--
