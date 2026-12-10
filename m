Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936535;
	b=kxXUpOTJsu3BYU353oRDWarpG7bCKk67XOjMMuAEyb8JZB7hKtUo2UgvAzoEs5yH/Ouu
	 OcIn+Ixz8VgoSD9VhlQqfNqXM4FncMBqCh+fEAw0ejGtwTdMqeA2CWXKuvP2fGcTJY37m
	 wUjWIJ/z8AI48fUF4snffYerWWyr9yN0EEo8cpyUMymEr6AUv7exkGSUGLR+09l2m9utE
	 dMlLfBjHAOmSwxV19lYHG1SiS9YRQO8DuV1qfaDGji4ADUZ72VJN/45w5E2P0byMxH1f8
	 MTmev+SPIVxeGxaD9tDKEbakmqDBXWUBy6m1khi/LMFMFUGEdXLaefAsTvSursBJfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=P1MHrxiLOHsHhH50+AbhgLMMLqZeNnrDOe3AtPgpwws=;
	b=3IdEbOupAk7GDCYV1tcJ02lvlc/MnKv2W7uHhDiKUHyefYXeMFiBj43clkcdOcM0xKET
	 syTb/82p1WQZ4g1dbgooUfZDvpSDqYmHNWj/KW5e8E59YzQMrx+7xaxzUnbZGuLRJpb/k
	 8FO0xGe2JL7hbTyTv2Yuy54pqOQgsnzjUUbNbIwyUVCLDRu2NoTB815LBuvw7etpQNKcy
	 dohYVbiG/oo7DWwrztlxf8Ud1ieyLufcynHu7gj1zGQDDiB6Mbp4UvnEKKM14RdMXk6MG
	 p1qUz9VT3BFbrKi1c2u9u+V61VlnF7IkixhwGExhHvJSaWXHJdocmg0dLXMDqAKbtVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjxbc666;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC6C606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjxbc666
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71c03f0e077so157310eaf.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936533; x=1797541333; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P1MHrxiLOHsHhH50+AbhgLMMLqZeNnrDOe3AtPgpwws=;
        b=vjxbc666axn1GLk4uo0rfWLTV4nejlro1Qv8XqyWP+v0d1DoXSUJk2vIr5Gz4nRxdb
         jL6sRq4o6OK/Vj7CpOurRh6UBX2LOGCrm8w370NNaEprDehxWBC26ko44jbo/cZT7wrU
         4mICvyE/vQCsc1Vg0sN97WGcG+ZEQ+8X96fgVxRTsZlqAcrfndPK6ejRC6lLXMh1va4u
         lwxSyghpCaQY7jkCXVirhN6vM8mq3d/qp3gwP683WPiKfoj6GgMUHa7mPTXFiPMBJ7Uf
         aQ34QiAe/mm1ljqV0eBZcxxcQjdIRD9BDLxQqlb8CmADtHRRQLum3fJ0+oTY+Z3kdydx
         vhHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936533; x=1797541333;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P1MHrxiLOHsHhH50+AbhgLMMLqZeNnrDOe3AtPgpwws=;
        b=J+B6xvJi1iDt4/WAVbtTIL2IRwD27EjCWU9aeTvDxUXrccbITmJ/Yj0cEcnhtAnbEY
         ZCduskEPohAwaJ3dlciEX6djaEsFAuBSKfKYJcvRPTFfYSb/Di2xt5427h/dHyBYh19k
         aoV7JKcrLIEnKF3HeV3TtUeGOg6lvjn72SvEY0v9YiNM04cDywNmbHbmJAIW9BK/RZx8
         d1mBDHBFvyL+BHToEMWit8RS113MfwUz6zBXuzH3zpM70BHcMSBApzxMSvydgXYQHLfR
         qm9KTbGwaAgf/Un4goLTHWjSMOIjpIoX1Nd2Amx4sqVczlHdl9kzu2kNN4GVoj+zswVQ
         Dmnw==
X-Gm-Message-State: APuU4Z/ccU9BuV91pEYJoxOb2alESSzGSNtN72nHW5KjnlNARftwjWZ0
	e3rzHMkeOpXRZblF1+Y31lJjiJ761SlEAzWCLKbNTBm6duihmQ5Xg+rn0q2tmQ==
X-Gm-Gg: AZFdTZdBBX2NZqrGB0wq3opU3NEIjSkrv9k7ebWB8c3D6rJL04+racai2k3pNLx45o1
	QCvHBKzrMigGtkODVRQgWW+kiXZdqIch1NZEmR/RgFGi0JGgwXFVhInSz5LNA5rma8PKCMCBQE8
	Hss2N2I2XAh4iEuZW6e2mqw7GPhOVa1mS/DI/vMjuTywpmm7MyBkEsYxFdTb3dyJ/Egxdz3G9LV
	9Gtp8g81nb4QNj6aww9+LZFxQqIShAQQtoI/ucRHUsLkQ/TwHp9DUuUp19qQCG9j6xODm3YMOWN
	teY0u0KiZagQfqBQe45rU2tblOe8ICw81LLXDR4B9Sk2i20fugeuHEuJDK82rVOFv8ge6VisZKf
	hNQ6JqGL0aB+xslNMnDkJik42QZi+XVNLVeJc7i6bXOBzqe4935QHojtIjhtuVS3i0WaTBjyhoo
	sn2XxdMp0iN3Zd1MtWYiV2udrtnSvPcymRM9VLURSq9ocyJ/aBvvzsqC/MmiNm+nviAqL75WQgn
	mcLbpnMXVMhP6hA9k3bEchvbFNThi+OU1VbRu1AIw0LWcShy9BbTgLYvMgdt6vpY5sx53nz1BN0
	1qK70E86
X-Received: by 2002:a05:6820:290e:b0:71b:c46:3ac7 with SMTP id 006d021491bc7-71c4cd57317mr279919eaf.4.1796936533484;
        Thu, 10 Dec 2026 13:02:13 -0800 (PST)
Received: from [172.17.0.2] ([20.64.107.195])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d578daasm78008eaf.3.2026.12.10.13.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:02:12 -0800 (PST)
Message-ID: <6b1b1354.a3ee09e6.19e00c.0a91@mx.google.com>
Date: Thu, 10 Dec 2026 13:02:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0398776433690390425=="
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
To: linux-bluetooth@vger.kernel.org, chandrashekar.devegowda@intel.com
Subject: RE: [v9,1/2] Bluetooth: btintel: Add TOP silent reset hooks
In-Reply-To: <20261210163235.4149575-1-chandrashekar.devegowda@intel.com>
References: <20261210163235.4149575-1-chandrashekar.devegowda@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0398776433690390425==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238840/

---Test result---

Test Summary:
CheckPatch                    PASS      2.26 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.52 seconds
SubjectPrefix                 PASS      0.18 seconds
BuildKernel                   PASS      23.42 seconds
CheckAllWarning               PASS      26.53 seconds
CheckSparse                   PASS      28.76 seconds
BuildKernel32                 PASS      23.36 seconds
CheckKernelLLVM               PASS      24.18 seconds
TestRunnerSetup               PASS      550.63 seconds
IncrementalBuild              PASS      23.26 seconds



https://github.com/bluez/bluetooth-next/pull/1336

---
Regards,
Linux Bluetooth


--===============0398776433690390425==--
