Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206147;
	b=GEFl7zHHcekOVRWcr1EC29BofStD0aUU8YlDVee1107mmfbevW8sd7F/65BLiq/edOpv
	 y01Lh+C6nDQ13NugBk3EmXTTiaw7vIBw14trUdl3Wf37m/ROxf15zOiCd2shCMI7pxjAV
	 pdz4WZfGH/qxq39C3eta06lepMqnNh+kbGjv4NCgTUvyuDJHI3K9V4RWn3EViCswFYlls
	 YRVT6zGf5rNuGZ69aJVmuswEDljHSkqgYI2OBtBbGPK48eCc5QmNV8afhzzNAs876yBI4
	 ZeP5xUV75lvJyyZMYRn2MlbNW59uxKIJ+ZUcn/Ekxou3RKYVSw1nhvLSL78cAfcjscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=PC94zJEcYvtdpikGRczOWWZ936sj3iFFJmruX2Z9um8=;
	b=uxCtyvhRM3ICGY81iN8E8hG8xA5mkhSXR/NH92GCqwYoubliNxqL6TU/xc9lys77ZqpJ
	 rUcUgyez9TnrdZ6bTGPDYq0oH8SBF0PVKBhgNfD8+GAwjwl8qbsmD6gm2Ay48Toe04iC6
	 FR1SFa1CRmajtO+KWdEsBpPoitxDNSak4/Pu8hh/uoQrE+i1DAH1sFJptu3D0PNJfyNs4
	 mZHpe87hAwVBah3rQYFe1aGvNXmX5rFnXNYT+q+ISnmOwy2XE17gkExy5tb4MwPnyUwsD
	 nImbmE75j2KQm5Z98fFTkh/a97Dp4iAbcDsCrR10yWc46EuCSgJDYhpYfL9OmRehETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alYRwguL;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3540606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 23:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3540606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alYRwguL
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2f2edb19so235737685a.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 15:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206146; x=1797810946; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PC94zJEcYvtdpikGRczOWWZ936sj3iFFJmruX2Z9um8=;
        b=alYRwguL8BJBprP3A/86bDU0Yb5Vl822ikxwxq3Dvc/wwPmrw3le6WUqpcQ94bs0OC
         /SIX1YAne/ECr8lOCBpMSRQqxZJTlvG9ZDfgrQVJ+6e1rncydgchYjJHLBt2gk7wCgHF
         brvaAqJUnwUgY0+lx9Gmif0OW8PWWzC7EbDKh1KKw8Dae1emUByu31lvMMRhxPosPA5h
         GkI8Wy8BaNoZ3kkil5g1OCydoQOtREtj0EHqaUnx87xtNa40vpBNIGXWDXgyxqzZAvHu
         d17eJS2wdf7s5Qc7jRGMthmUQnStU78t+V6mO3/W+Yc/sMfmEUAOQeFeD9XgJg1AWf9W
         q4aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206146; x=1797810946;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PC94zJEcYvtdpikGRczOWWZ936sj3iFFJmruX2Z9um8=;
        b=nH0eunxFIYcPNDbpJHS7aufQrbEIwYkg7BNap4oly6HX/r5efCNnKhjb2XZaD+W4KR
         cHaQMHeLej34ii0tpm6E/e5Qx9pdRifcV3vcTpOuoEbGXiAovH+3wacNu/6dGpQCzv+I
         uYJSWKyogMhBpbt7Dm6q3c0Q5AbFhaiq5dmaTDNQ/ETOX/1JK78EIlkxvJoCMHHSgMSc
         TaR4cu4+JuYG6bu2CNaodCsqg1dRkjNM3DADyLlPhKtPOk1KX1tUOodHOlTJutZNFNGD
         rbKcQ197wxpg2PBibMS3p/iZVPEz7Qg5S7+wGm+c34x04lb7/nBOES46PG9VFAHMszrJ
         uBhA==
X-Gm-Message-State: APuU4Z/vIilvALsqydLt7HEg8697eQ5M4uaxqNlnNGiLLM8F5nXo/wDx
	cXuwPjLS00YHQqEFTrcrWcQ/rOOW+aQnO+vxaS1KHa+aVHIsHj6wEzn2qLjgyQ==
X-Gm-Gg: AZFdTZd0UnRcortxu9iftrl0MHMSUKvEF4TdI4PyJ/FEQczD0xPaxi2lNVBuej+eTMx
	MX0v3O5l5WWSgjTF8OeI7U5QPfOaDv5BFTNQdqbi60IA51NAT9W5akkTGziVV4iCbMpDSb8yJHc
	faqWoe1qH5hS7MQFOQPJZdQxiTctzOcYNx0embwTeRecJNnD0m5j169SqsdmDaJ2Df/uOfB8RSq
	H41fh8Gk7m0tPnRUyNU2iZu7I0oVBQxpJ0ugy1DTgb8yjUrlBDKbG3ZgCdyf5AnSPbgEEZsOMmW
	rn1F3KaB4TaFXHP2+ue0+3ymlKCI0Pmq62EqWFtQpCknfh11WxUzGndDKHSKAY6ITTjrq5AgkYY
	L5O26V+8y0U9olAnywh+3sWiePvbRJlnBSOD+NjcZmo+vOO+v3I35V5LgrsNWQMJlL9kcykeIeE
	eC4j6V1eu2WIpQgtOJzT1DiiavK+xF2tKhSJPgK4CQXV405oAERVPsX1Wt+ZuNzqQRUE7vn5y4N
	i/a93l+pLkIeICGtdNMC1BTq790UosnWMDzILzbW/9ZW0bxPPLM/CExaRIpUwNehRDDSk9U613r
	8P5tpXlW
X-Received: by 2002:a05:620a:29d2:b0:949:7502:69c with SMTP id af79cd13be357-94afdf59337mr1149607585a.73.1797206145810;
        Sun, 13 Dec 2026 15:55:45 -0800 (PST)
Received: from [172.17.0.2] ([20.81.230.134])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2720a3basm254502585a.9.2026.12.13.15.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:55:45 -0800 (PST)
Message-ID: <6b1f3081.4001fe38.1bca9e.9e04@mx.google.com>
Date: Sun, 13 Dec 2026 15:55:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5532952504166518038=="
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
To: linux-bluetooth@vger.kernel.org, venkat.yadlapati@yahoo.com
Subject: RE: Bluetooth: hci_sync: Check the command support of Read Sync Train Params
In-Reply-To: <20261213-aries-hci-sync-v1-1-1f5db1ab4b48@yahoo.com>
References: <20261213-aries-hci-sync-v1-1-1f5db1ab4b48@yahoo.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5532952504166518038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241749/

---Test result---

Test Summary:
CheckPatch                    PASS      0.65 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.30 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      23.13 seconds
CheckAllWarning               PASS      26.20 seconds
CheckSparse                   PASS      28.53 seconds
BuildKernel32                 PASS      23.18 seconds
CheckKernelLLVM               PASS      23.76 seconds
TestRunnerSetup               PASS      549.59 seconds
TestRunner_l2cap-tester       PASS      15.82 seconds
TestRunner_iso-tester         PASS      11.58 seconds
TestRunner_bnep-tester        PASS      2.92 seconds
TestRunner_mgmt-tester        PASS      84.96 seconds
TestRunner_rfcomm-tester      PASS      4.16 seconds
TestRunner_sco-tester         PASS      5.15 seconds
TestRunner_ioctl-tester       PASS      4.27 seconds
TestRunner_mesh-tester        PASS      4.18 seconds
TestRunner_smp-tester         PASS      4.04 seconds
TestRunner_userchan-tester    PASS      2.94 seconds
TestRunner_6lowpan-tester     PASS      4.12 seconds
IncrementalBuild              PASS      21.86 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_sync: Check the command support of Read Sync Train Params

32: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1365

---
Regards,
Linux Bluetooth


--===============5532952504166518038==--
