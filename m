Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662550;
	b=BAlU/HcB5nlhH84aMwsBXYUfImpu+mDFjk6O0COXH5jNxiIqv0Vv5IH5QRUfjhvlUvHX
	 dtEYpv9kmsqzxo7bPIW4dampU5xZn+XJo5dbGpvQbxAwozDfpspcDAAuWNL6wR2dD2xC9
	 FZTYwfgjyyG8vlSi0p2uNHDPhUrs9tLF0rwJImI2SID0RyKJpxYg+ju03o2n/UqqmZia1
	 QB4MVl5wLAYgPsWIh8hBaKHduNYfim5bu6EKP5mn4VkXhQh4rtVvJCm4W+m5YTISRT8CY
	 5LM8LPJD6+pE7teXpFusjqxMU/rCyv+ge/7PfxMM5AuiCVydjeRFgwWIGNG4nUaWQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HhI0FCtXxKrWuFifZuwfYcVP/a2Jq1mwnpgLNoRf54s=;
	b=XyXi9S+kGJU/nvhZuY+uc+CxDe9wqomWS0g8dvIEYBIjx6jzFp4gxAVS1OVaHwJWW9q6
	 x2R+rYfr3raqRxdzBor8oU0Y65qmTtO1wlCFTRWDL68K0vJODKkezcGp+VNG6tR3f0ay2
	 1sJXZCgvdmajKQFZqqEVpxswOjTinYFTwOGqpC3VOZ3XYAKltYYPl1g3toY4Jv8VKdRFe
	 xZ0WHnrFK/uwpLgJjq8eCWCCGe+jJs1bOzr985DSXzR4PV/+Kd7MlR1cJkvRBvAgTsqY6
	 GxIMVVwwZgGgn03HP1l2IsaJYsCjtwTeN+vltVbom8BSykkCm03bDwqoCxs9Q5afZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QujNKNbb;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88167606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88167606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QujNKNbb
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2efe591a1f6so12814505ad.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 08:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662550; x=1797267350; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HhI0FCtXxKrWuFifZuwfYcVP/a2Jq1mwnpgLNoRf54s=;
        b=QujNKNbbTSI6d+3JWImuSON8YSUMutPNaThTexwJnswcFONRYY5grd48YAYGTwZmSi
         yILKxm1bFwIAlgIpYasBSY4DTu4qhI/cjfiTN/BW0x4SqW3qo/+68Y0t7+FKs9VU3ic+
         VPfVBaPg9nbxPwPD0302NhpyvkefNNKzkpgoJ3DBPJC3tbWbr7//8pBsA1r/DSVw5On+
         S8VWe739vUqlCZ4ZjxPnRKlGbqeRRJDfylkqLsV4e30TerzBx9lvKICxvkHA5hhFBdVm
         pEyvq2wAkhFgQk9AuUsIOGaq59jenqH0HbWpelPkwR3BoWv8mLOE6YUuiQwz+/hgyep/
         FwQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662550; x=1797267350;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HhI0FCtXxKrWuFifZuwfYcVP/a2Jq1mwnpgLNoRf54s=;
        b=a3jgztlynI58tUY9mjFZpVzAPqLb8MNU7aeW/+weUdMLb3iyu2wqpthJspiGtqHSCo
         6JIQrnr8sjq596eHnWedg04LGnlNf4BTH1DdkK/CX9GHK8rPQzgFQBhqZwqkq8oC+Vhn
         FBTtiQqL5AfFiUXu+Oaww1TrLxZmflTH+XdVYiuITV4izMHQpQXZ/PddO7LsnJwuEh30
         ndVgaSt80dUaDiIm4/4lJJmrQB+gv4ZQ1PsEysqoKuHX8TgAaKV07TRz4rEitd2vvVKS
         +M+x8tPZSuSrmljzrzOGlkDa043FqzM1w3kzCVLoLLBuk+iZOfNNo8tu1uKRidnYhtR7
         Mshg==
X-Gm-Message-State: AB4q+uHh8FVAXV6tOfcGmVp6PZX29KD1o45sM7MfUT41wp/vR0P0AbgU
	H3ekxwfNZ9ZZYI90XLAbNuZj7jxm3OL5VSDX0xGpzLZn8+SG0BfOV93l5MPqsg==
X-Gm-Gg: AZFdTZeEhVBPbPTU+LmN/aM9qQuuV2sNIgSuM1RS2rfN6nnC+f7hNZGetJ9D3wikHZI
	bNrCrqNhF6xI7FAD+RT2NtZ8nooL6W4Bs2Tf7OzUQKmN9W0maXtP5ryNnNl3UaGhVP9XtMPpyGV
	KgiX6Pv67FNsAQ1qJljiWbrmspExgrKs4iC14BoA/6wttIzwuUZPnCtZ4BIowLQblwWr/a0GPSQ
	hnrmc+4HxVfjjpMhus84Ts7kZmmDZvaNWCPaAQ/5QNqCbEb2tylY2RUBliq93SEQAnVPHKFwaFW
	TTuZqatsf0OUmlrC6vRgfbRJLvlHXL5p/8sXsnRifqorrD2b/407P0KsPDTItrwy/fWnAqOTBGx
	Uidrf1RALUPPMF/cbyhbbgmn3k8bnnCzj0awQbRO/EL6RqxXurnU1zOVWNOeS3PEk3/I3f8XWez
	5F49n6GeIYi9RkvulEMvPvNeY2/0GuIXe+DSPn7588G25lROx4LfRQjHp7GQJ1dis4qHBA5/8rd
	9KYW0XuzrqyExouwx9uTmwpQXwJ3eD4iavwqJqQ77Fq57ad3NM/Zhpgc8Rui7jENg==
X-Received: by 2002:a17:903:38c5:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f1ba195650mr103367565ad.40.1796662549634;
        Mon, 07 Dec 2026 08:55:49 -0800 (PST)
Received: from [172.17.0.2] ([172.171.103.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac04sm53567125ad.20.2026.12.07.08.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:55:49 -0800 (PST)
Message-ID: <6b16e515.b4c5c36b.3c2723.0ec2@mx.google.com>
Date: Mon, 07 Dec 2026 08:55:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4966549969552570167=="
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
To: linux-bluetooth@vger.kernel.org, zhangjiayi1014@gmail.com
Subject: RE: [net] 6lowpan: don't take RTNL in the short_addr debugfs getter
In-Reply-To: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
References: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4966549969552570167==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233995/

---Test result---

Test Summary:
CheckPatch                    PASS      0.47 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.18 seconds
SubjectPrefix                 FAIL      0.05 seconds
BuildKernel                   PASS      23.91 seconds
CheckAllWarning               PASS      27.05 seconds
CheckSparse                   PASS      29.16 seconds
BuildKernel32                 PASS      23.98 seconds
CheckKernelLLVM               PASS      25.82 seconds
TestRunnerSetup               PASS      565.14 seconds
TestRunner_l2cap-tester       PASS      15.36 seconds
TestRunner_iso-tester         PASS      11.44 seconds
TestRunner_bnep-tester        PASS      2.86 seconds
TestRunner_mgmt-tester        PASS      84.71 seconds
TestRunner_rfcomm-tester      PASS      4.10 seconds
TestRunner_sco-tester         PASS      5.16 seconds
TestRunner_ioctl-tester       PASS      4.23 seconds
TestRunner_mesh-tester        PASS      4.13 seconds
TestRunner_smp-tester         PASS      4.01 seconds
TestRunner_userchan-tester    PASS      2.89 seconds
TestRunner_6lowpan-tester     PASS      4.03 seconds
IncrementalBuild              PASS      23.00 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1302

---
Regards,
Linux Bluetooth


--===============4966549969552570167==--
