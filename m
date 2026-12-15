Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324354;
	b=Z5VgJf8jDAt/IoTmXb8V3SW0pcTVVE1LRlX2jXemrhv1+BTo05Q2nDgyNJQ9CeWlprJK
	 Qs6mp43RRLiwSIpvgGWa2O0wHaqyPtzP6OGPyp0qYnKugNM/BtQNaw4RRoysxLDClbSdI
	 8RFDwL188nvWEzkciJvYOwNABuTTIP+LeirDtIpe+H9coE78N9tQt7HETV0LpQ5hFP67p
	 7Ma1/mQCUCYLDnIldB+oMXVHIW1RDf/ZA0EmVYMaNZ+1HsYGwtrfUgO9rYyR25R5qoNMO
	 O8ReOK06j8m9WFkhRCERIwMDO143I2egypxoyU4wqaPeLHwwqGfuypsg0KkaKYtJXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=l5hSjpaHSkw0Enves1WsMZNNB+wcwzUXPn6y8NADQ9w=;
	b=i35oCyFL43D+4X9IPF+xRuxBzaaqUyebr5MRmYlW40UrqnQES86Xy3mBlP5dE9KlkimA
	 azP8+htBB/gFL0wHNYgPmBZs/7ruOvaQAz+vH1/H/CltVnr0g1j9SnYzMnQJnqkNE4e/U
	 5HTe6pTiZPYwgi/yKG//ZwzxVR472fPCLbGpGU6cr82xRho1BpnVYvn0CFdJJuLNYoP7W
	 zY6UHR6bKO+Mkc4mqqMyshmwe8IHD0noOph57nNwlU5vvwTT8IFXr1PmxJijKhZ1mSQwV
	 li+OzyiixRQGLrPHF+4zCr6xi7KBNG8atkAb/5YB2Ns5JQHMwmVkMV+rL3O6NlhERjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzbiRef6;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6FE606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6FE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzbiRef6
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fc7e8596fso5225191cf.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324353; x=1797929153; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l5hSjpaHSkw0Enves1WsMZNNB+wcwzUXPn6y8NADQ9w=;
        b=LzbiRef6+2zCH5qWjtgujeXjhDOMjSK9ki4P0HOvD1A+X11CeGE1IWiYh8gGnCwRwW
         SN1m3HnX3S7O2hJcgnjq6hne7kvV046VcMj+Du1juDEgWl48tHdNgeXGCs6/pErrwL3T
         1UFoZhqG1eZXZAyCt3a1KJDT+9duKh0kdmGLgslyYOW+JpZzEacCZmg/8ogzqqrPaFr2
         LGcce6dexjsn9uYMp3brEElsZqZ1dOjpNvKZNb0YdkrFS9O20kWKTow0CWJJzKREYzCC
         pXx/R5/d/HlhEuh0T3VpC2QVTK3u9lszjUeaPxqfwpdctjI6bsHKTm/L6aOULOAKuSgL
         SzTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324353; x=1797929153;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l5hSjpaHSkw0Enves1WsMZNNB+wcwzUXPn6y8NADQ9w=;
        b=eoCZDDfBeXeDhWbJv2GId6bDskKOdjmhF9jQA31hmCHSlbdnDmtJTUNa6NN9Bp25/K
         58BEWpDxyx3qAiQ/jLqnyHEMti3WoRABFDuJ7Hv5B+TMRhQ7h7S7WR/6GA4QF8x4kZoo
         AxRX6egkUEsFMpoGvwJZejVanBh6De7+qILN4lePXO1tgJKIN2KTexY929aa//3j6xe/
         BoniM9IZQNBcF2UBLnrCfDb6cCQPWmHMOHrhC0psxzvxhSd3Sbu+ONKSsqtzEw7cRFIN
         a1MN99BRE/ET4Jn8jOp1pQwIqzWrlrf9uxXo7gx/ygsqR30KvDl3gJidQXf525dCa8eE
         10nQ==
X-Gm-Message-State: APuU4Z8ug+bjMbi9R6EnS9Cl0Ifm+UJ8btnDVPqO56GAldoIGByi6vL2
	J1XgLHRaYWOTOGejPRkm2MlErfg5CMTpHvvZnJCg+ZCX4YmAt+Am86mSDNmZHw==
X-Gm-Gg: AZFdTZeUPiv2ba6T0HnFl7QBO0+XT7ucagYvGuIYcgkGV86p79sXrufrIlM9YCzBGSp
	h7DyDyqVegAMtA6qvg9VwDB6lDSfBgGWx3i+NZUavEFAyDs7iUu56pfKApOjulcGA73lhHhsLgM
	GQuILA12P+0qKfj6o5x/SPAfRTeO5nNi1D6+lVN0AhMDwX8Et3i7iwFLS3OhFhf977+zZBSwRky
	D+aPr631g+DBHJd/ROC7hucJgqeQE5JV+09bBlYsCf9wK7C6ZBkcYWCbLAfb39/FeDW1qElGVyg
	zE+WpFXIbSaRyHqQdK2IhL8gJy75TXMz9TC/0mhogH01vfk91qpUqPnC0objflMQxRGciWZ8Fko
	CwmYBgW76p3UDGlQzPoLtAhLxoqusZKI/mMACuscXLyw8dqa4T5W+gUUc35lfbcdV9L9gKWda2f
	y7uyw7Imyi92FvZoZwtzGNicao+XbDua7RoxDf9tj/nnyGl4TAj+1O9R+tRchbWFuNDSul6OcPP
	Z+27diutAk5VIGvACyFM+eeO+UDaZfMM1AR4z8TO2FKHSgtxp0Ap0185XW7bgbx
X-Received: by 2002:a05:622a:164c:b0:535:14f9:3efc with SMTP id d75a77b69052e-55eab5c43a5mr180069591cf.53.1797324353038;
        Tue, 15 Dec 2026 00:45:53 -0800 (PST)
Received: from [172.17.0.2] ([48.217.236.179])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560331222cfsm6848571cf.7.2026.12.15.00.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:45:52 -0800 (PST)
Message-ID: <6b20fe40.4565a6c7.1917f5.96f2@mx.google.com>
Date: Tue, 15 Dec 2026 00:45:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3612505735625156378=="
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
To: linux-bluetooth@vger.kernel.org, arc@empyreal.works
Subject: RE: Bluetooth: MGMT: Fix discovery stuck in STARTING on failed start
In-Reply-To: <20261214-bt-mgmt-start-discovery-c4128f6b@empyreal.works>
References: <20261214-bt-mgmt-start-discovery-c4128f6b@empyreal.works>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3612505735625156378==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243315/

---Test result---

Test Summary:
CheckPatch                    PASS      0.70 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.32 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      28.33 seconds
CheckAllWarning               PASS      32.06 seconds
CheckSparse                   PASS      33.98 seconds
BuildKernel32                 PASS      27.87 seconds
CheckKernelLLVM               PASS      28.14 seconds
TestRunnerSetup               PASS      655.19 seconds
TestRunner_mgmt-tester        FAIL      89.84 seconds
TestRunner_mesh-tester        PASS      4.47 seconds
IncrementalBuild              PASS      25.88 seconds

Details
##############################
Test: TestRunner_mgmt-tester - FAIL
Desc: Run mgmt-tester with test-runner
Output:
Total: 531, Passed: 530 (99.8%), Failed: 1, Not Run: 0

Failed Test Cases
Stop Discovery - BR/EDR (Inquiry) Success 1          Timed out    2.007 seconds


https://github.com/bluez/bluetooth-next/pull/1373

---
Regards,
Linux Bluetooth


--===============3612505735625156378==--
