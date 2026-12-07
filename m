Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662874;
	b=1VmtAsSSiWb++DTN0NLwJw0O8XdIEBlLi4f9gVLf0qeRKRLt2rS0o6XtjH6qX9NHKZpO
	 lJVV5E8G6mrtIHRnbToW0zUb3JOyntIbtsMnQA+ylh0cCkcvdvRZcWqgzv76o+8kYu/Q+
	 SEwDKFmqv82htsecsC++Ee893b4CyEePRHDIWNXMTHJlEwf+HJ2fR0gxWAkSXA8b3Wk0g
	 tmgUqsxyf0F7sSLDymivjXS73Gm3mqj6fynfofwaoSJlwOL/EnQnE2rO0j6Oa6RfWVmSq
	 KC+nHgcz17moJhsvmjibsiaO+81suSLoZF4XXUeBbK0cJlpcIKcpvvQZAUyUAIraJ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=zEQ+UD+KY468a1bT3a2eDhRuVaA8vhCCgDCngj2jcaM=;
	b=zi/oQgVR73nMeXcTSJanzaTsguYxeJOfiQHYd+1z1vPwJoIPZYOESxTWBCSCjT75jGUa
	 aiz9zE49z2qzRjEv5BYGXoUp401pTeH6Q5LdEqaW6hdQdS/GgP+MKj8Hpag4PhBQHWlCZ
	 JcYChpg4JwlzBoxTn8DROWb/1ZGIfH+8hGAkosNX6Pm2DG+IIeFBmhoXeEqa9CM5jROgd
	 hTdxEQk/UFaiK1bhC1kckNfXI+gvpJD8gWB+Or87zm/2GQmdDSTNn1UDjDBRBqOxxDzH5
	 /d9q1Y80tCDLEVCj11wgpafQyuzjyQ+AmCv8HGErgFM6x1e8PS7zjrT3pE0lImVwoIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMVOLx43;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB9606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 17:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMVOLx43
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so6461216eec.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 09:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662873; x=1797267673; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zEQ+UD+KY468a1bT3a2eDhRuVaA8vhCCgDCngj2jcaM=;
        b=NMVOLx43axHqzZdRIyzDm6qs/jXpni48dVPkgO/5ay3JDCV86DbeZg0fm5PDPME8+V
         GOdyZwBZBb4zarkIp5HLJlRodhVDMNep8cogwhuHpT7dyHRs0THHJHqN9kR9mUvR3X7h
         7AhqIfHVoMWe/kreazk8tImdh65k1qX6DUN9UaQ1BgIgyCcZBy07XjFQ29IEXRHSI7Y8
         6faQMzcrLo1eHJ/oWXpD3aPJQc4ZzJfQy7bmPpVPzg2Ijn6jAwVQxM401DLTxOOx7FrA
         MKJy8VkW0os60X1RIV5z9RHbOt/JE206mvVwKQ9IQVD0pOH4za+3mISlaQfsV7aD2S1a
         ka0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662873; x=1797267673;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zEQ+UD+KY468a1bT3a2eDhRuVaA8vhCCgDCngj2jcaM=;
        b=DBw2p+T7s7jEic7b8nn0DlyGNRVVzbr6SNMLIZ46V1qxGwvXTua/LJsGze31tN4mxL
         m5qeXF2L3w3x3Ko/AVUMF+EXmVDGIxBlMgsVKyzjAvgMtl1Q4jWnP/tWLdEJXmWa+Y+J
         ZVmHkBkwQOn3OLztn+17ItWCfhEE7xMiPfkKqNImW2p1OuT7IPhXX0GpKXjAJu4GSyou
         90gNBX/dAQZIiiBS25XDTSVurQYjokfUfjwfCc8c/Mulmwgmin70K2x02ZnBAzESLzQ8
         5Ht9trymdRZrGMegtq67+apzsQiGSrlsvdlN4KFntd4fiUivvji/Um0S/5k4ZpeXN7t0
         Bmow==
X-Gm-Message-State: AB4q+uE+PcpJDnUOf7QwNnX8Kg88OIUouC2Wm4BcezvcgQvpXOM79cWL
	Fu2+SjO/5SBhfj02el7qv45pUsG7V8d0JIAOMmBdQjp0T6+W+ZYy9BG2vcqLQQ==
X-Gm-Gg: AZFdTZe1J+/96dD/lzwbuPC5YJXVCaSesKsoVGpGDrCpQKjiSBXQUClPvOpKalM85Zp
	+bbOcxYaGHHMtVpE1oRCyNxCDW/BA1rZcYD0csngELuN/waJAj1EEWHLtPwb8WNIy9QMl7tdLK8
	T/yT2FnSLGXMHXyPVTN8HhyJQW5BJxcJefIq1orKfjAF8mX0G6dmjg8AusLZW9k8pHU94aqCHze
	NpQsug9wfeitFYlwpag04M7eaNDpoAdtQpM/AAdsQ6SjGDfNcBLgzIFQhgdxvh1WXOKUbIdjPGa
	pnF0c3pTxkOC8K2j2qC8bz3I7YnNIIALYL4+XuiTFarqtoQLgqcn96TXvajIa0OTXrDyXZUIPJD
	AVGxtfIT9BUs2KZLIp4dXsvqs5BXxWxJoIGvdmjD6hGkIOvKitAi0cueG5pOBHRLmASHXh/HZMz
	3UCbzjWf9U3DindAQ4YaHYE82Jx9G/JPh5VFi2k1yd21uf8wAgaE1AHCrRUtqcDwPK79A+PaiZa
	gZ/uGnM14xcMwWu2wQ3AxHnSCE1pG7O/r+NtF1kwk2Jljlx0oePLuYKa/Gr89zdePpWNLiXuH5I
	Hbko9fc=
X-Received: by 2002:a05:7300:e9d6:10b0:387:5d44:942c with SMTP id 5a478bee46e88-3875d449641mr10539357eec.16.1796662872625;
        Mon, 07 Dec 2026 09:01:12 -0800 (PST)
Received: from [172.17.0.2] ([20.169.77.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm42345250eec.15.2026.12.07.09.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:01:12 -0800 (PST)
Message-ID: <6b16e658.f7c117cf.15f8e3.d9a3@mx.google.com>
Date: Mon, 07 Dec 2026 09:01:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3528466327508332238=="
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
To: linux-bluetooth@vger.kernel.org, loic.poulain@oss.qualcomm.com
Subject: RE: Support for block device NVMEM providers
In-Reply-To: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3528466327508332238==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1234139/

---Test result---

Test Summary:
CheckPatch                    PASS      3.44 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.53 seconds
SubjectPrefix                 FAIL      0.16 seconds
BuildKernel                   PASS      30.43 seconds
CheckAllWarning               PASS      34.19 seconds
CheckSparse                   PASS      36.20 seconds
BuildKernel32                 PASS      30.33 seconds
CheckKernelLLVM               PASS      30.57 seconds
TestRunnerSetup               PASS      704.84 seconds
TestRunner_l2cap-tester       PASS      14.79 seconds
TestRunner_iso-tester         PASS      17.21 seconds
TestRunner_bnep-tester        PASS      2.98 seconds
TestRunner_mgmt-tester        PASS      89.00 seconds
TestRunner_rfcomm-tester      PASS      4.40 seconds
TestRunner_sco-tester         PASS      5.51 seconds
TestRunner_ioctl-tester       PASS      4.50 seconds
TestRunner_mesh-tester        PASS      4.36 seconds
TestRunner_smp-tester         PASS      4.19 seconds
TestRunner_userchan-tester    PASS      3.05 seconds
TestRunner_6lowpan-tester     PASS      4.34 seconds
IncrementalBuild              PASS      50.76 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1305

---
Regards,
Linux Bluetooth


--===============3528466327508332238==--
