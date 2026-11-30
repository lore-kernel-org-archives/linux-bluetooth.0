Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055969;
	b=xgaciKMzDprWNRKkhT9aQzKKSHTGsiyyjTYIDe2VUDkhO+7c3M4OV4/mYtFI0M3MP+s8
	 lT3yWYNAYVol5UGmZ0kmHFanhexwvqJbCi2XMe+l/rEBOliSp5+2HH6uoExSEqsjVi5BU
	 4IYEzgpokLVyQFddHekM/eBtOU215i4lhoQGlQ/TB2SsfC05WO5/1JNYeusmslnighaE4
	 P0KpJmL2AdzHqiMN3bYe/DZYWgIUjb1NNradyy62+52cDDvRtLob2P6Ucv6CZSCdrAZYu
	 ZKQ4JnnzVteFmxr6iaQAxRh9QVsc6nrRPJaSdqHOKusgGEtbZHVLYCUNA7yUXU+MqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=vlVegS3Dl/DtzmIgf5VYBTYrAqV39yBg+vDaeeKAGU0=;
	b=gDT0szCqnse2Z/IJg7eXvHonmAcNmqAGugu2PCJGmJblkvGRq5T0ZzQpn5YOTl27GXdT
	 A+Fun8hg9/E8cNTiH5VEhArM2ru4j5vEkoBxfinxVirLjy3pb/X0RGZaDsTC29kmYqt7a
	 WYrmUfmPNK2pRQWFn875Mhb9nAhbkVZp3sIp8Qe5fcrIWLIOD3Sp7OrHSieSOLF9iRsR7
	 Aen/gDGOmCDDTSaH2s9KxIr94A54HL84PPST9MlYFRsy8niSE5kn4mshnDwdeYt/rtoy9
	 DxH2oU7HnINby8oymynfQDlMkPopa5hZdtVmno6kWvQH/Q6cahP3ay2wOeSmGcUyJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3XcRA7O;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A96606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A96606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3XcRA7O
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad047710aso6697671eaf.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 08:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055967; x=1796660767; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vlVegS3Dl/DtzmIgf5VYBTYrAqV39yBg+vDaeeKAGU0=;
        b=C3XcRA7OZyj7QTYTR9UtBH3S+k3yQIA9+7CNrsDSMr1Ghd7dD6nJeOfUzn0ArVm6As
         qhpBv37XYSAaU7WCtfeX1NqDjXFyzo91HrI4BDdHf34bVskgvPbOcHAttkuMDX8HBZMH
         4lzZ4oj+Hz6KiRFRw6VFqsAIUdJWQ94q4CTpbW67Si1qulm6Pz9gtk2gOys68EGNMyue
         oNc3xlWlFtyTmr5oCfhb+Pr490apdRVuy3OAXB0GQvn4owJAgF97SySTg4SUWqs5mcyx
         2GWedjVhfoF0LUE4jf7wlQwFlz3sLCfFIWrp7r4FnYI9m+tghyKHizOFH+r6bOF1kVqJ
         DKhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055967; x=1796660767;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vlVegS3Dl/DtzmIgf5VYBTYrAqV39yBg+vDaeeKAGU0=;
        b=t59OpJwg2NEztp35rpizZcEgudD2ZwfRLUpacK3WHyUQC1YRnGpUvFpVmxAJBHeBSJ
         nnMFzIhE7CaiH05+ju1cLdNFrV5lcyfInIkBUxLMAJpNceoFKB5EQeBRiLNUNQSzFMjf
         iYNsghIdFWlzRd3eBdM0PNobvBqhLzUOd5SqGcPOnx0QxYbYlefgio+3erPLKclpoQyw
         Rh9qNXRPqisB5yZ2DGUqbdXkGisW/wc2Aer4D6kaIZ00O/wX/Zi2JzdxxYoe6ZhgI/5k
         KaaxOCc8+yV80v8wfUuBEUzJ/mGf3NsJWjpYVsNQt335MQorfu+3PDI34qSelNHcC0dE
         FvLg==
X-Gm-Message-State: APuU4Z8RS5Rm/EhhIn8nng8OIqVL5dO+ta+gwxKQyZduDLbpe59jiinP
	u6utZkpVfVnGu8ZPAraYgnffhggGviunEY5A8jHWlH+1Bjpgk1MBkJae9giT1w==
X-Gm-Gg: AZFdTZeIqWx0S7KNwLZ78/lwUZf9QlqG1TFqGoc054ugXqOse0KPMgQ+1o998M6wz19
	muvUpyNZ5CLY78WrZ590PDnFjnW1Z6Snez+VMI9/I70SKX/WAASmd0qCTHEC5vALn6WZmaWiXKY
	jjPrPOIIZCUdyJ4Q6ZUanoxARPaLsgjs5hHEqt7uL6uWtul76fWwfvaP0+HJa14m2/K0n8SbLBq
	QtBw9rgPy8q2nPBnGftz60YLJ5WHzli5Offpt4ln3Uy+AvJyX2v4pCYV7z8rd2RKky0mF9IXR+u
	hNMLfl8ACdjBhPNyT8Jy1tuLU3aNn3iO13Ial+n7I3RgkBE7kzz5AThUcQvD2S4lCn7XxSHhtjQ
	S9/VIjooXdMB0rjN1eHi2Kc/cF7ADVlQ/HQNg0Y9tJHEUI2BTI9PDOTdzYEZfCKMxdqsuBzTzAx
	NIdR3lJ3qKqkvGsV5gfxB+pw8xbXCMAdIG6otOuIIAtP4w9tJnpf/Y2798N23M4kJstOeBaOxpY
	wrOyVg4szv2YnRouS7BG+JvleGVDdpq7JLgnepjSn9raUKi6pzguqfFihHFHA==
X-Received: by 2002:a05:6820:250c:b0:6cd:3fdc:5ff9 with SMTP id 006d021491bc7-71b395c5a83mr22474069eaf.74.1796055967397;
        Mon, 30 Nov 2026 08:26:07 -0800 (PST)
Received: from [172.17.0.2] ([20.64.17.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690f53dsm23357645a34.19.2026.11.30.08.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:26:07 -0800 (PST)
Message-ID: <6b0da39f.ed0b4dca.1747f.2aaa@mx.google.com>
Date: Mon, 30 Nov 2026 08:26:07 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4875116538897897564=="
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
To: linux-bluetooth@vger.kernel.org, alchark@flipper.net
Subject: RE: Bluetooth: btusb: Pick the MediaTek ACL OUT endpoint by number
In-Reply-To: <20261130-btusb-mt-usb30-v1-1-b23101b58349@flipper.net>
References: <20261130-btusb-mt-usb30-v1-1-b23101b58349@flipper.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4875116538897897564==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226739/

---Test result---

Test Summary:
CheckPatch                    PASS      0.55 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      0.26 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      21.98 seconds
CheckAllWarning               PASS      25.72 seconds
CheckSparse                   PASS      27.57 seconds
BuildKernel32                 PASS      22.55 seconds
CheckKernelLLVM               PASS      22.75 seconds
TestRunnerSetup               PASS      501.69 seconds
IncrementalBuild              PASS      21.54 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: Pick the MediaTek ACL OUT endpoint by number

42: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1256

---
Regards,
Linux Bluetooth


--===============4875116538897897564==--
