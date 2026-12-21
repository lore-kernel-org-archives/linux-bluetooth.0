Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872606;
	b=ObgXo0nth9WLY6nOEQnRXNf22rPUWLD0sNwf16fT2JFV9dsCELRD43VW0oqeTIce1xKX
	 2iRLQIFx2+WVWQO/hubeuetql+WHd1HXryHSjTLg54SlNBNBpaNub4JveFCbI0BSf2nJf
	 CDljdqY9JUu1z0xNvZMos05rhwrei6w6celjKVZrascySvCk3I2XRMLSyQWWkJURZay7E
	 3222zP5EvCervZ2Byf9RtT2cGniaYzk4CeojQny9z0uaU2lznvalFoJW68RKkllgQamMS
	 IHBS4TurjFvHRXdmTv0aQN+51WFqA9BZxHZJ0EVQlokeS6d8CRVfc2Q9JLC5SitDDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=DBoxXI9byBfKB9f+l+eHimhxql8S7oPk9iZtTMcUzug=;
	b=2/p3yMHQP6hiGnaSjDsS9YPL3kmtkkXs+pUPvsL9N6ur9kwHXmVX7NSY0dCgaTQneFRf
	 qpIwBir9VbeLbECxk4Adv9n1ANDWsrrjazvdpfYbwASkf1FMPJceoWhIf9GhBL6F8WGGc
	 Y2cmHui9mh44D3gy09LM74WfGUCdszKmwlqsBmxrfWFa39NizcCnRuvSDga2u35HJnsVl
	 q5F0X2G1RFKTYYi3nV40k3nNNqyormrQe9kxdNfYhM9XokJYtlWeMr5eXweitmaqzVbz5
	 ppEll3d6lqjFTpDDTKbv1kP6EMXs8tU4arHOsbOWCH6NosixT4dm9PDPOXdvbpNFjgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAQJ9ZII;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1511D606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1511D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAQJ9ZII
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86649c36fa0so320102a34.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 09:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872605; x=1798477405; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DBoxXI9byBfKB9f+l+eHimhxql8S7oPk9iZtTMcUzug=;
        b=UAQJ9ZIIRnxW0UlCOjXp+TMUizHHlyQGyDK2mkvMwl0D/nJFJ9gWFooGy+79bTfF33
         SuCuB9TC14MRI0AlHikfu5vgm12GdolnTay4UqUcUt4mL9TAGRs5vca3w8I9VVITq+7J
         kX7RWUHDxBD/sB45gYqN/7QStXyhazO47nxjOnvtDvoySbabGHAFtNRpxquJTrwmT5Iw
         nQ7yRtddnkWTmFxWs7Us75sZgtBprdO0cjUl4uaWJmiVMq6rUfGeqEfwt9ehmc+C4l1t
         pyAd6VXKpD07qlrXAR5za4TomlOEan/PzHs27OMPZDwV39Ktqyv4irCco/r1r/6QszD5
         Lcqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872605; x=1798477405;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DBoxXI9byBfKB9f+l+eHimhxql8S7oPk9iZtTMcUzug=;
        b=VogMtIiWS0ASsxE+MKgCeAGcYttganm6amnnEAMRIiFyB78YQBBolj3dErmd1fBdOz
         Alr2h2H7+p5GjvizMNxCuy4L6PlHfTDIYAdHK8EPgx0aRBJasnfp1GrktFzdnOsY9iSH
         EL1Sys3imRVExv65S/tQp8TJm5cvyA7w1/Qrj3/Cypn1dMJdlwhkgYkws2rj4W0nELh/
         2jyetihD3QkClyjNsArcO2Tif0e09x6ajfqcgG/dknVKiQ624IN1jwAuXkqOPcLzE3S7
         m5nZofnkk3byBp3Darlag5zynS6udLuT0EYsVMdAIQYBV/eoHn2zjJBD6RwRFVmndj8l
         8mhQ==
X-Gm-Message-State: AB4q+uFftKKIdHjLlmkjvgGII0shth/POfC64DmGZ358mmtq6Jbt+qXH
	wJcBM6SheSFihm1GBS7bdYK6AYhx12T36GNp7S1dpinjTLq+4ZTnnVta+4DOSA==
X-Gm-Gg: AZFdTZdt9fEtwGZwoNrAzMJ+N+0/zSIquLwia5K99LEiIp5ErqYyyPp6J0IpYPitd3/
	TxLdDneG/TWFXiZdVzkHHA2ib21WiNlWzvqff9nAML6wHBghyivxs4nfyWFIv1gg5OlmbVSPtW7
	s8+GV6Lp834JRw97BlNp34Vp3SG2xHO4Zq2YhoH2b/u65rU6zJGKS50rc7EjbdxCeXGq9sgE5fo
	IQZuKFtSKA7CteVET5Nt+WPgfI4AjfbE8LQnEUJFECCwKPcF8k6ln6Z2tDOWWyYz8352eHBlH69
	DE9KCJrHeQl8R1peBDK3t+Lka1Sn0zPB/EZMJS53p+cl6MSa1Nlb+mUA/l7D/F+0yXJwBJBEK6f
	x3lLIRFID0gTqPlZAax1R51tmJWdNxkAjx9snAvyPzcmcdepVLg9yPipRVJDhGBWyUv2xNOsi+e
	mdeCD3+nREvNgQyrzrVjIfbQzpT6aOCIwe4UYu4m4krHgoqDVK4w8V4hPaEfAbyrsUZtTFSaLU2
	gePJASdCnDMSgVNQIpjxdl4m9D638JOIQ8IM2oiaTjwtiXxWq4sS4/QkZYev48wEqEeMpZGFqDI
	Igxl7g0HkAR+JGnfVV8m8atmjyo8wwWa
X-Received: by 2002:a05:6830:6414:b0:864:5334:70e6 with SMTP id 46e09a7af769-8667aee66dfmr524544a34.0.1797872604831;
        Mon, 21 Dec 2026 09:03:24 -0800 (PST)
Received: from [172.17.0.2] ([132.196.39.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm7364837a34.23.2026.12.21.09.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:03:24 -0800 (PST)
Message-ID: <6b295bdc.aa8c0e54.50f72.2455@mx.google.com>
Date: Mon, 21 Dec 2026 09:03:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4459435827089852528=="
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
To: linux-bluetooth@vger.kernel.org, aluvala.sai.teja@intel.com
Subject: RE: [v2] Bluetooth: btintel: Add FSEQ support to the Intel BT driver
In-Reply-To: <20261221090326.235024-1-aluvala.sai.teja@intel.com>
References: <20261221090326.235024-1-aluvala.sai.teja@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4459435827089852528==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1250296/

---Test result---

Test Summary:
CheckPatch                    PASS      1.26 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.28 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      24.60 seconds
CheckAllWarning               PASS      28.22 seconds
CheckSparse                   PASS      29.41 seconds
BuildKernel32                 PASS      24.04 seconds
CheckKernelLLVM               PASS      26.65 seconds
TestRunnerSetup               PASS      559.04 seconds
IncrementalBuild              PASS      22.79 seconds



https://github.com/bluez/bluetooth-next/pull/1427

---
Regards,
Linux Bluetooth


--===============4459435827089852528==--
