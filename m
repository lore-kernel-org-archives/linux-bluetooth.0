Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630075;
	b=MLoy3VUvhtJvmBlq003pihC1jPpjNQdlv1ftJC7aDPKHGNvf668e+Bf8NasDAZLyWhLT
	 MbCKvGIwsVz5ZXxBdHJaYx3Pjli/QMMkZsEhC3R5hbCqhgYfEHiUruRnFmiLMIwg5gKef
	 OcUa7c3Lux2xTvTO4C7dIjgokL4CpGeSwr+aOLvFWeflvIe2o3ayUU/uQtLYismYuz2dL
	 TLcFbJlGUlQV5wtr3UO2Kpdq5J4zrSfjx7bqQRXaE0HjSEVq4h7hQYVkrz9Xpr4ye+XWA
	 rFs4mlEnrTpPA1Ycs65vKxe2OOY+rL19GH8lfN40YHPVhmgo706mRY5wrpMzvp1TGhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=AFB2D1KkXxppX4NZPhrmc517HPrulY/Go0FErpTO0Ks=;
	b=CiqpUm5k0R66bzztZclDLaFxfM6XCFA0NOxlTPMSu98/5lYVt9o8b0dsFdTGSmoT5nZa
	 rmJV+JOE+GDQcodDtFl+X9YS1rncx3bsuptVcfZtbiBF2OEFFxrZYIfoam3IrlkkgBU72
	 +QeclCIbbycYVjg6LNtp6a5NtWOG8DAY02YBaQdocoscV5uandm6JpbV++Xl3wdb/vx15
	 NDqqsO8jkPt4z6bS+cvW8WOTsMjfY9U34JcDq1tuMbUWa39MQMmgn5+fTKXyklY0/3dZo
	 sCU9sheJCKbgNmfjfPmZsvYu7DJ71J1axLOcObUUOiLhAhedcS7Dn7rDHQOx3182uSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3HDKg9T;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C969606A682
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 11:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C969606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3HDKg9T
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952643d2dffso916979585a.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 03:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630073; x=1799234873; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AFB2D1KkXxppX4NZPhrmc517HPrulY/Go0FErpTO0Ks=;
        b=Q3HDKg9TG82FU6SmPZ7d/aG6I8KnZqbLzW8DvHuxKnJe7oSb29sp0G3zIzjWYXXj2e
         x9kCgVN7rrEPv14y1jwckcfibXLaNj/eE8UTnBdW1+MQURaFi65VKbU0T8WuDrWI/C9V
         wmC/dsMYZSU6egXH4PHRn2njKH5w5c9qcrmJ9kTK7/HJk6eUQFkG/xRYyaj10fRtAZ4n
         9u03nB8ilWeLmbMxf7mdoshHefG/kNitxQcmVenLYQ9GQq6vYh2qzCIDgtSSXAYvypXz
         oxtmHVAdTdVNATpMS/igK0p7P+eQ6KMrYm0lHR6cVlclcleoaq8fK8+PtaEcVbD4L7v5
         l2kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630073; x=1799234873;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AFB2D1KkXxppX4NZPhrmc517HPrulY/Go0FErpTO0Ks=;
        b=QNujxSbqtmDoy50Zz4cW2V9FATVLoDAB6pWbTwFtDiFosay0IRRft79qGRkzMangAT
         ARXWMWwdzmm8HhWe1PvfzMVDPOvHHb9zlsgb/UzchLWGycSH/uJoBuhuMN1Mb8sgUfz+
         2bLzvNZHhpfvMjpbRJRKS23KWvQNLQ+0fd6Xw2bWvJIwiIg3XeU+/Oc4OqunkvIByjWF
         O51vmJ4pGO1Pew2go2tEjMQ0h++6ywArI3jBs8uEcoLh7CYT4pBFLp16+iqfupF3nkMu
         9a2res6NsaUPbUN+Lp7QitkGv/0Uge8BX+uJgVodt0RDr+tgLTyhsvQtg1Zje0QfSTeI
         LMuQ==
X-Gm-Message-State: AB4q+uGgO1Qd3r9Dwre3hScSyM6LlmHFAm3IVl54OdVHoVqVbjRl4D0D
	6pID7fJ/TyAJ2Y+mdMxH4qqGeeEekasUJOXBEkyj/X7Qt+3jp0bTYQB0AKPa6A==
X-Gm-Gg: AZFdTZdiXwQFuN7DAuJEppMtxNMZ5J2WE3139KSgWvrcUgH+2UEp6HTuBhiWM1zZrAV
	QlnnKNvjs9F7PTik58icuOY88yyPAdpQbJ8DYikSIsyvFTBGw53T1Kix7UDcE5nA3w88hr8yXwO
	GT1HH80vKcjm0agMtX00LHaPW0InUC/9VBJr9+35SuOq+DEiFDTyn4YI4dN6TU2AiFtk5gpuUw5
	Etm63V84aWGlkZdsKId6YBlS6Lhcrw1fO8ZX9qRN4wcNCpZTr25AoqglRkxvYww19/QGTo2gOql
	14o4Ae8tMXEjcdBZLj2nhGRqegh2jBnNox1vRCVVPYUfAr8ee/ATeW7mVg0+ka9uFNEmrZn6Zgh
	WMgTj5aNf8z7SesOwlYU/ptq9vUFpVnJZMtMwL6yiWWERwnlybmlCpGTB0vV6A+JXxqt940SFf/
	neahBTNtNM+pBEtlQO17irt4mTro8IjnSYeEPzLLRoOT5m/iEYzO91/vEvWlcWNYZkAk7IolzJy
	zkMiwuIkJvSR/X8tL3T5yGA/stVNJG2bprImaRNmKd7Vl2fsYwbkzqiZhslIFV5fBidNF/0zzvw
	7WHlOyFukA==
X-Received: by 2002:a05:620a:460a:b0:949:721a:184e with SMTP id af79cd13be357-9562ba39291mr4918155185a.36.1798630073206;
        Wed, 30 Dec 2026 03:27:53 -0800 (PST)
Received: from [172.17.0.2] ([172.193.10.193])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm2546000185a.12.2026.12.30.03.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:27:52 -0800 (PST)
Message-ID: <6b34eab8.6451e946.a035d.2c93@mx.google.com>
Date: Wed, 30 Dec 2026 03:27:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3007373450120226699=="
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
To: linux-bluetooth@vger.kernel.org, ye.he@amlogic.com
Subject: RE: Bluetooth: hci_aml: add support for Amlogic W165S1
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-1-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-1-1d9da20034c4@amlogic.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3007373450120226699==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256903/

---Test result---

Test Summary:
CheckPatch                    PASS      3.90 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       FAIL      1.71 seconds
SubjectPrefix                 FAIL      0.63 seconds
BuildKernel                   PASS      31.65 seconds
CheckAllWarning               PASS      35.48 seconds
CheckSparse                   PASS      37.96 seconds
BuildKernel32                 PASS      31.32 seconds
CheckKernelLLVM               PASS      34.60 seconds
TestRunnerSetup               PASS      748.72 seconds
TestRunner_l2cap-tester       PASS      15.70 seconds
TestRunner_iso-tester         PASS      15.18 seconds
TestRunner_bnep-tester        PASS      3.21 seconds
TestRunner_mgmt-tester        PASS      89.27 seconds
TestRunner_rfcomm-tester      PASS      4.57 seconds
TestRunner_sco-tester         PASS      5.62 seconds
TestRunner_ioctl-tester       PASS      4.70 seconds
TestRunner_mesh-tester        PASS      4.55 seconds
TestRunner_smp-tester         PASS      4.37 seconds
TestRunner_userchan-tester    PASS      3.27 seconds
TestRunner_6lowpan-tester     PASS      4.46 seconds
IncrementalBuild              PASS      33.61 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[2/5] Bluetooth: hci_aml: split firmware parsing into legacy and extended helpers

1: T1 Title exceeds max length (81>80): "[2/5] Bluetooth: hci_aml: split firmware parsing into legacy and extended helpers"
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1476

---
Regards,
Linux Bluetooth


--===============3007373450120226699==--
