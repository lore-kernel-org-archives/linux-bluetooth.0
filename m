Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749098;
	b=oZMjDwLfTGKTJ4EerCe/HaH3wbclLi1mRaZs5J+rv4wykWZJ/LoVWurpKL1S5rNoWJ/t
	 V4oGpemr+xeiqyPU0f6XkF7OyYNSy1lqGQIG5qREZ3EYVzfL0Cfl3Cv49CQo3FBCRALUf
	 Hy3W3ohOkRoRZGeVkEL1AouEWG0jVrKBHjyw2w27GZ/ckC2PvofcmOQqtzgVelxlcjiBE
	 jF88+sKPxIi47mTUliv0Msr7AZmpvjJtpzh0qOGGL1/oj7hNxRewgJT0WYD3jkyszco+i
	 EW8FeqGa2qfJL82PipEmOzLG1TMZ/xpj4MFkYYvmAaaFSjsHgyG8aSx55zesWK1IqDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=AdZLX5rIrKD7gDnX7Hh8lucLuWm4Wv/PdsSJg/MLp9k=;
	b=XbAiKLKurVgSxpFtcHcjUbMzuc2Qh3+Q9Cx4QLC8cImRsH3GduuLcbSknW8wwmCqD51M
	 cnOUVNz8BXd6sVCmATZx7ABSgtnCpuQnvzbqb9KeZ7RvLnw31Mh4/t3uJuZ91q5bmV5D2
	 45+cfUqc5aHU7iE0xLV5llISBM8EexjpEpz4m/EKX6b+EEZ/plkMAE2bEbzySz5lz8WO6
	 sh/zGyTuuL7fi0TWAOYSahuxnWGRXTH6g8+GGefsQBIa7XX80Em3FcIOyX2GE6Gq6da/E
	 JbddMZCI66uKDhRQWNz0Ria7P5oBIzwrDj9d08n6N6IMsV9l7pwGfC91oOGBVUaFsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAARRD2F;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8EB606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAARRD2F
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso316056d6.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749097; x=1797353897; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AdZLX5rIrKD7gDnX7Hh8lucLuWm4Wv/PdsSJg/MLp9k=;
        b=cAARRD2FArblzyBtwbSAB7RqqmIYx196wBOp9OmoP7jq1qjXn4gVuAMviPNQjCaSWt
         0l0elDS6TWq1lVKTyU54bmxhRbMPiMGST+xqjFdaFxHg7VGNdPW9iqde3cnZbvi0phtu
         egwGtoeXGdKm0h4Qucc7kohR2KaiwXYQuaFV5mGnvuwhQFUvzHEsp2kk7/vMp9q2NkXW
         TQF3uBIwj9kaGz6WZsuuQQa6b/Cb8TXreRh7A+uMWrgez9YFYFVHAhCJQsDDr5VQC5N9
         hdmvzm+abXwMsh4IElmNMMZsFvUlyvNyRMqaGktZb+0MuXzXqP0Xvmo8zuFCdxbr4qgP
         ZwBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749097; x=1797353897;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AdZLX5rIrKD7gDnX7Hh8lucLuWm4Wv/PdsSJg/MLp9k=;
        b=1eV7bkfIMyAmgmqxXNZhpA6/gmQ4CIFHFtC1HWPmPGSKUtrljHV9a1KRyseywcF403
         gDNnJpFciuf1f3UJC4Vse24pVaIPUgNPEBRhDxZjc7awI+i6bs+PEuPDMQNCZtxPW/6y
         GbR4ckZafI3+un4apu7DD3ufk50wLK+Do8lNcCDPa9J/oqDyd4HuckW8w/k8oM7FF/fM
         I1Eicjn5jDMrPHv6filN7va69c3k4hRYJJEN0g46yfYJhqvRKtRUt3KiuANvbhK+FbAl
         Sgy5Fp6NBPl0eOyJgkzOSXl7OqI1eBocN3bCsZ+pDdXs1GpUh242noXCbaew5F+0snjt
         fU7Q==
X-Gm-Message-State: AB4q+uGO5+MaGqU+Izc0MDot6ycOWLm8q5aZLxsZ8Dab9ZXrwY3gNyS8
	3/fVK8mJyLgsSg47VuI1Z0LxydTWZ8jjxSjoZpbprh/ZePPh1O1JvsHWGhu1ew==
X-Gm-Gg: AZFdTZehHOpfyhD762ZDbnxxhTDAojJeFOHO6MsGsODvUHLDA9Z/IRyxCoq+sV7fUl6
	6J1fEMYIRlonidxgiaqOBz1W+whhh36EkLhcoG/WpkOTLZt3NNt8aa4pwDlFw/aoa2tfl+7q84T
	pfZDmKarMX16w5vIIU/zvaPN9WAFa9MwEDKZoG2eU4X+rwHIpS4xmzaU4yBh3+AzxwoccfGNdoz
	aUyzhEtiZupDN6liZnSJfZAQo5+mRXAB+vhDbVThKO9hlBEkF/fe/RaDFT5kosPUWrQzWHBXfZP
	wynSWjTexRRWHdPGLUe3Rc6nSE2Db4mRBtyn68wyuVipSKKD0blhMkimBEx98MSubL1JRirBX0x
	GcNcBT08TO3TF0GtJ4nd9Ua/MPxY896M5I5E8SSfQt1tbjXnc+7hMZO/aQGzUNcHZC4bozsyk1c
	G5CRgXi4MfQgNcU6QrhuerCD0KlSVlYS39AHArKLaVnYHjahHUGZExPPMb+EgTacOdfizmk/Duu
	P/TazF5V/o43Damnoddq78feSLbvT56bxZ76LZdqVAGP9Kjw2aZYsL+CMwzFeW5J4P9WYm/6dD6
	LTKzTmXnoVeJzQrL9B3orknFPyNrjXPR5ZD8AHbVxpesH9aGUmQe
X-Received: by 2002:ad4:5d4e:0:b0:921:dca4:f926 with SMTP id 6a1803df08f44-921e2465912mr203427216d6.21.1796749097369;
        Tue, 08 Dec 2026 08:58:17 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-118.compute-1.amazonaws.com. [3.41.210.118])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b6264sm117751966d6.43.2026.12.08.08.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:58:17 -0800 (PST)
Message-ID: <6b183729.ca403881.1fd1fa.7497@mx.google.com>
Date: Tue, 08 Dec 2026 08:58:17 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5669982970862667195=="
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
To: linux-bluetooth@vger.kernel.org, lee@kernel.org
Subject: RE: Bluetooth: Fix 8 critical and high bugs across 6lowpan and HCI drivers
In-Reply-To: <20261208115641.3436920-2-lee@kernel.org>
References: <20261208115641.3436920-2-lee@kernel.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5669982970862667195==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235595/

---Test result---

Test Summary:
CheckPatch                    PASS      4.18 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      2.19 seconds
SubjectPrefix                 PASS      0.76 seconds
BuildKernel                   PASS      20.46 seconds
CheckAllWarning               PASS      23.31 seconds
CheckSparse                   PASS      25.65 seconds
BuildKernel32                 PASS      20.62 seconds
CheckKernelLLVM               PASS      22.39 seconds
TestRunnerSetup               PASS      476.54 seconds
TestRunner_6lowpan-tester     PASS      5.75 seconds
IncrementalBuild              PASS      27.18 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2,3/8] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()

1: T1 Title exceeds max length (86>80): "[v2,3/8] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()"
20: B1 Line exceeds max length (127>80): " - Set entry->closing = true under devices_lock and call cancel_delayed_work_sync(&entry->notify_peers) after synchronize_rcu()"
[v2,7/8] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()

1: T1 Title exceeds max length (84>80): "[v2,7/8] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()"


https://github.com/bluez/bluetooth-next/pull/1317

---
Regards,
Linux Bluetooth


--===============5669982970862667195==--
