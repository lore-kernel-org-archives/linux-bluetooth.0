Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394664;
	b=5kDEvVBWEhwcbvSGwZEfSFMdk7BfFjPI0w/Mh5v+fqxpnmdrIKCxxUCbfK0IURntb//i
	 QV6aMl5RjyxM0bPi8syLe05+Gdf14yygJejyP6ba5rQ90nsOm7VN//AafNNWMEg8jAPP/
	 Z96Fg9T7UuRK0l4Cch6nJdfgiNha3oyMQ0/zh9NvpJo1ovf//keU094pgCTwIAcsZ9VAj
	 G7r26yeLoruJEE3B3CFg0VDm91Nki07sVBP6BKFLtDyCCceU61U7x1gvhma4STi1MxEDN
	 HtIrw5S5TQUnsPv1EBi2GAFBjk3ii1DGGSeIZeSt5GKhs4/s5bhK176D0t4ZEZlb6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=wHT2zMHWqb65O//CjkD6qQnKfiqs1ArZDl7Geo+kZEs=;
	b=IRziNADnMt/mQTogAR5T57KzraWMZi/zANx+pddo54pJLiPa6zxXtHxVv5yUP1UY+7pQ
	 dt7Y42KKUIuChS3dserJ05ZfMSCIPp3FwBqZY9BpoKRLy8tA8ZFP0liuZ6tItbBUbbBNL
	 w0DhgWf5nsvG2IGNJSXtBWQnX83BQWAzx2LAl0DCvA066w0GSA+RJmrz9LDGfbBlXP5lH
	 675/eqgpMPjbo7QFfeU0hAklN0mKVN8F5NSo2BjFf9c5wdpKPeClAguA4nAKrP9/GAP2l
	 woEi/EPkn4FyxYiXQ7fGo7d7J2wlcX1cWFtw+e8Au25gDKU50ggb/7lCPUodscCYANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="esE/Wq4N";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DAF606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 04:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esE/Wq4N
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so863132a91.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 20:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394664; x=1797999464; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wHT2zMHWqb65O//CjkD6qQnKfiqs1ArZDl7Geo+kZEs=;
        b=esE/Wq4NnzAGhYzKjbUnoBPzfXcWZz27ilRr4TKM/IeYIWhaJ8zvYQGUMF2r1iBiii
         znash3YcOI3+FbsfxzPeUBmLyOz5rj3ezkbBIewU6vSX71tEFjEcsaX0/llWchRg2SIl
         p7JdrCO6RIUDlbtRGk0kW9/dU4t4XWIeQitCZDdsa+9OKPIYCPs8zk7XdpQ2hApR6DHy
         LWU5ZXWDFdGzEjRU5q5KdUu/WQ0eDfv1ZFlosNVIoj9pKsieubruE0f3nQKhbhFtfKbM
         9AmuS7bkSwAQBqB4vSIKPc1LYgjQ9yXjowolEKzjMOABkimLNJNd3MeIFLpQOHOGjyRj
         sHPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394664; x=1797999464;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wHT2zMHWqb65O//CjkD6qQnKfiqs1ArZDl7Geo+kZEs=;
        b=BH4bPOsMCZQjUxHblthUN2cAe7EN/e63B/GBFmTE4RWsO1pMtkaG6C3iUIncYbziVP
         lnl4DRE2xb5BkytUUmET+m+j7UEciBovyYfJS8SAzABQZhDPG6WapUqo7u3n9yAFYgWU
         oihkZvm/n5lDUKMdFM+aRtuxhiQ4P9NKyHLxk6rnYazWpcWW9FUX1wwiYH3EiiLeA/kl
         2DO13p7hTp0csC7WYKPoUUAHc1vI8UtoNY+nFQCWXrhKuSP/EOpn7OdAcqZo5w0YNbJg
         gC01Fsdpog4HxXraz06+AEDoQKjuRuAiK+q9j8airvbdn6PbCXLzn35bDihOllNdyd3G
         zF8w==
X-Gm-Message-State: AB4q+uE/yZiGLLkxZj9yiMuNgHIjGKZRJisgWKjn+s3NfhhD5TBgW97f
	tLJSiZhe6INIG3dCT0Nu0Y9XNsYY09WhGQsfBLMpR+DSnHY7XGttpclMJeMk1A==
X-Gm-Gg: AZFdTZdg8FMWeJ2npdv/f4UQ3vxCITn/n11yzhfdyZMnaBdfFdjbyArJZUywPBR7tKP
	3Dto0AmVtU/aNVm5PdZh9at78FKLy+AQcwheZPyiEDIn+iExiT7vcPhS7tV3Bo2MgKLswfrSQUH
	1EP3EtL1/ibwv0LoHZ+jrUv2Yld0yNISrN9mFqtsURh4YQIQAkeFn+MMM4OuWFbGQR2kG/mMn++
	Gw62k9tCgOR1Z0Jtj2/VCpAbtFmAG+LYLCIoEkUk102w1/QMNVWZ6sMnPD5ElrpVvGvSl2Pyy1H
	4XjdOlCyGpe1lTzthMXXNVv7FSMAOz7h4nZkR/38pITBXcXEtMyDO7EEASORhfoLs+voLRAQ/sr
	TktcyCef5N1AzQwOvWMYT9PdkwZJxQpfabOHRDGWD5RMh0YwnOtQHCjO7SXyAEJJO4SQrhgc0Oz
	N+jfZDWAvvN7l4fwa9MAVjbpgGWZ4ViZ1z8m9Z8rNuELiZLvhvHCeLFj1HflMvcaQAvpvq30JkK
	BapF4QtuGmcr6sh3AUhMS2vSJm9DUOIpY91Arevx7J2ndX5bL5E9+9qpWA60sGoKmb6jA3SlS9a
	yJ/j0wC8sJrpN0MMrTi87TsQS3xQB1fXy02fh+/d6zq6Fx2jrQd1/nlWCGuFAb989/qAJ9xgcor
	l+BweSIQ=
X-Received: by 2002:a17:90b:384e:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b94c945e9cmr748820a91.30.1797394663767;
        Tue, 15 Dec 2026 20:17:43 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-167.us-west-2.compute.amazonaws.com. [3.42.157.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352f1945sm6816113a91.14.2026.12.15.20.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:17:43 -0800 (PST)
Message-ID: <6b2210e7.b74ca295.3610a2.dc76@mx.google.com>
Date: Tue, 15 Dec 2026 20:17:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6926756322247305187=="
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
To: linux-bluetooth@vger.kernel.org, chris.lu@mediatek.com
Subject: RE: [1/2] Bluetooth: btmtk: Move the UHW register helpers up
In-Reply-To: <20261216030639.984885-1-chris.lu@mediatek.com>
References: <20261216030639.984885-1-chris.lu@mediatek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6926756322247305187==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1244865/

---Test result---

Test Summary:
CheckPatch                    PASS      1.35 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      20.80 seconds
CheckAllWarning               PASS      23.77 seconds
CheckSparse                   PASS      25.15 seconds
BuildKernel32                 PASS      20.81 seconds
CheckKernelLLVM               PASS      22.17 seconds
TestRunnerSetup               PASS      489.18 seconds
IncrementalBuild              PASS      20.78 seconds



https://github.com/bluez/bluetooth-next/pull/1384

---
Regards,
Linux Bluetooth


--===============6926756322247305187==--
