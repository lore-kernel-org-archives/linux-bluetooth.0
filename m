Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746884;
	b=zxD8kezRkGmXLgMKku64ooxPnW5ncxWrWxJJD4OpsKxYYQTVsMAJtMBweq7bPiNnkcyJ
	 ++RBRf03cjD1OA2gJwgDYgeBgTC/gsJe6V47gLBPvGQv3uSCpKlSBrQZiMuhDP4bnC47O
	 eiFpSWmgUf0NZO8WUfBuu+oLKSSKrdjhIgnTXuMpqPOIujdgKO3XLl1rMJoNgfVk3v9IT
	 R4kP9TBjO0DDCuSKpnDuRZZ1t8K0SgVOASSL73QhOrA086znN3CLswopV6O24hF+8M+oW
	 GBFad1LCt5wjy/4KS9YkJd/zt8t57kseFDHtMkjrDwuDU5um2Dwb+m9HsrbaRBrNbbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=1fB3QthzazlUUa9eIACkvFdY8J1+HCGfDFMiUHQciAg=;
	b=cLQ2EuEaV3ks7xpjXfL18rmNGusdWik6tiNFL3iojIIr5eLT+aMlX/E2RpJYtC7oorQY
	 aVmWQH6vz7/5jJnGH6QTfO92aTjNrZbxnH9PI3LPTa1HkbaCuQ1PEySVhfSFTkrcSoRT1
	 qLFCNG9YnuN18HJzA8xyszwg1BcxwWqw0R/jptlLCT15JjBrpLGBTK+G1ZXOlo/+aXCIS
	 CbpZmTsuApTQns5AQoI1EwKxugbu/tklBIKlN3M9pA0XGfYQnajUhwjtWGLUwel06FZDJ
	 yYUK9IhVe9JtzVm+D8OYmcb3z4P6y2c+4gu+euDTWSPedrLyyqy2tI3styY2eeHefBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBitlqIM;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74ED606A684
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74ED606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBitlqIM
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so10093872c88.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 11:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746883; x=1799351683; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1fB3QthzazlUUa9eIACkvFdY8J1+HCGfDFMiUHQciAg=;
        b=hBitlqIM/SJcSXOnxK02/ZtNW/OjZyBxQVerNu40+KCVVZ8jWjUrR39T0punEt2Q1e
         7VJCF2VHs+Rt5WCaAh/hEJQUoHrDwzrged23MjnJ+tYJeZGlWJgnNrHsi3QTewzt1hr8
         ZuzVXXz0nmlSebA9Tj0If5kyvz+UR9Zz8Kgbaz8oO7NDo80eCqrXQz9HQQsBkKDZYfHl
         ltHT7R17rdr4vECGdAT7CytErOPJSim9hnBgOq39CT/AaPiel36QgzeiZ2Gem46WLbT2
         Fp0pmwxnXbLdQ1UK+ozhCSayL5zsr4zTb16rVTVlLXdfUhc12LxbaJh9abPbijcMCG1j
         teCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746883; x=1799351683;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fB3QthzazlUUa9eIACkvFdY8J1+HCGfDFMiUHQciAg=;
        b=WzT56KJJmUvcIAMAoxRabb82iB3XGPTmivWg6hRg//uf7VXKui1ofZwIBQzs++T9Ai
         aWd2S6Ha/q9DINyxJDaEUZ6wFL8fN+bbPD1+7ML+OVPiy4C1RV/6RnElj4rAPdcz0oiz
         NeD9ITbQ3s8af+3qtzBuMiDanV1+hc+LDnUnsqosgh2TJIipze81DRTThI7lyKE+ZnDy
         DGu8Z3+H4hmSumjNU83+R6c26UGQArNdvXr1ppWvQNvoqFfwq72tHesJVVCCCKcxJNRp
         mmibwWqeKXnntRtVClmKiBzfTKDMRpzN+YtsV6arn6UJ8Sj6Cjw4hFhqYBzhm/d/KOCY
         B2rA==
X-Gm-Message-State: AB4q+uE3d3hnrqn9fCKx9wh+Zu/0noTR3iq97mY9fKz2FHtvuPEJeRmH
	Jwk1fYWydcEYZULgPiE8XPtpxGyCCycTjdo+SVlxvj7lxh3MhDHMSyn+zfunFA==
X-Gm-Gg: AZFdTZfY3zdDdIxYqK/lgqeIj5qG2uHT85C1NKoUg6Nm9iOVnQQ41uglh0RhF9guupQ
	qxgb+S1UslwhuJWDcxIHeEkQ3Ose+6S9h2xrqksLWaj8WK8mRU8/oy4qYe5K/TTQzFQ1/nIDIJ2
	R0S4GVQzCIn8sQtNdzHHPpyTnTu8AK70edgpZT6gTNhfTanbiEm3csUJ3X6yrdhl7VH9PrIA95l
	6XjKC3FZ+J8kx2UfGQ+ofMHKqHppFppUgI1aF6FSYv13ybUoIoqlE4/ivpcB15GFcWVg5W8J5aU
	MyAu88+cNOPses6je+K0v0rXYVvl1PdLzV9yH+gwtqCMlQAhxEi+geIe/j+mgOB0sHGVhEt+FbH
	N106rsNJLeAInbJTZ6W0kEwMuvWKcjJiUwrIqgzdkZjG9c61IJZNTvwxMlPHpGWWB98IIWINvCf
	wTkR6JY3SDiQx5V58rnXOiLZTUacb76nkC2LSC6yct+mNcBAEbm2KDRbXQZ/6Rm86BJYLheY35/
	W03PS6qdiZkwZKCHou99KbxspyFQ/eXilufCYlMLuQENXZ5ET3MCbYGjSlPHbm2IKVwps+Nanvv
	gBq5JrI=
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr26019986c88.1.1798746882934;
        Thu, 31 Dec 2026 11:54:42 -0800 (PST)
Received: from [172.17.0.2] ([52.234.6.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm107355234c88.9.2026.12.31.11.54.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:42 -0800 (PST)
Message-ID: <6b36b302.ccc6ed06.49ac7.be99@mx.google.com>
Date: Thu, 31 Dec 2026 11:54:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0604834391699606138=="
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
Subject: RE: [v2] Bluetooth: hci_sync: Terminate BIGs at power off
In-Reply-To: <20261231132207.1983814-1-rolandschober1968@gmail.com>
References: <20261231132207.1983814-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0604834391699606138==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257843/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.63 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.21 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      30.57 seconds
CheckAllWarning               PASS      35.22 seconds
CheckSparse                   PASS      37.77 seconds
BuildKernel32                 PASS      30.69 seconds
CheckKernelLLVM               PASS      34.31 seconds
TestRunnerSetup               PASS      748.61 seconds
TestRunner_l2cap-tester       PASS      15.59 seconds
TestRunner_iso-tester         PASS      13.15 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      88.99 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.59 seconds
TestRunner_ioctl-tester       PASS      4.64 seconds
TestRunner_mesh-tester        PASS      4.47 seconds
TestRunner_smp-tester         PASS      4.35 seconds
TestRunner_userchan-tester    PASS      3.18 seconds
TestRunner_6lowpan-tester     PASS      4.38 seconds
IncrementalBuild              PASS      28.25 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2] Bluetooth: hci_sync: Terminate BIGs at power off
WARNING: Non-standard signature: Assisted-by:
#152: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#152: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 66 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15138091.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1486

---
Regards,
Linux Bluetooth


--===============0604834391699606138==--
