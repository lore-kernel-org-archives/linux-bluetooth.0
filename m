Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797729612;
	b=HhRlsRQo0AB3442x9yD1jHsTI+duzJUKEQYD6Ezxg0DXRu+6ahj631l6Dio0leDlFEGi
	 18mXID8HbWYTBZ8tFbXfI9dIN1e/4op21ZpdJGNnEZht2OMX60XkfY3ALt4STILGQhc3W
	 EtysJFvXKJhQV+p0v8i6ji9e4tmzIFAQMcT+dkdGtwOqTLP3Nz7Ee88zJX6vvoU9DPzK7
	 cfioZja1waPqXw0JKE01TlmV6l3MLjmeuch5HLbt0yTdgJWgZ/16M75ZbR5/N0Es1as3r
	 D90N/bqr+fGQu5A832BLeqSMIzSGX/FxBEljyYfQVyAxzb3R6Tq3a1qyc+nEUM9LSFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C9ppdFSYaLs+IOTOU2YAUN6bfMNvJfMQ0kIlzQx/5pA=;
	b=CZpmXFjjpb8411HOUM5GwQyuFAdB5Sps81nZ7GiaG9N0O+f7Mk5Iq7Ro8dB5RiRsB/V/
	 ddDpb/IglhN9N4y09if9WqgeXDcllXMt6xwyXvaSxO7+itMqdIdD6l/XcK3zvOg2cKe1H
	 uYFcKM1pBLLchyc3CQCtdsLVxontRDqnYgK9HF8GAvSPX1YGL7A3CG73zL28MjdDSlsF/
	 bzRZ8SUo5M1wEU+iijV87muh7cbG/dxEr4oEeQ7Muu2+zFXgiwq96LbjQYZ2kky04JoLQ
	 mCfJG/2W0r3vBt1fHziXANwLro/y1ys+ZChpBm0mLItuiyDMqs1i6vzXQEJaja1TWgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHUk69Q7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83838606A683
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 01:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83838606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHUk69Q7
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b623183791so191919c88.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 17:20:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797729611; cv=none;
        d=google.com; s=arc-20260327;
        b=hobqrcHbwYS4Jeo0BuQGsB5fPip0Ml7y2mXGREtFteHbNRzxhFULqnK+d7xeMM6cm2
         wUDx1V8Wc33WpYk79dsjqCdlH//14zrQ+ugqSviVaoBeA84HENq4VJ8k/BD+KvAW9mMn
         ZDlMIOEWI+GpKmyLixpDrOJTsKE0RWOTKnhzIkQyLgye5vFgVV64q2CeBlRGOHzJVugz
         d+BRVVHNfuGxIaAuN+t1MiVuQcK67RHrr4jb52bPNY2Qc/7nT2zXbDik4tAVK+WwNIIX
         TxjLggDWWNtJV2cO89BNmv0jW0RfSfn17F2IZGT553BsL01hE8+kraWhAAgIt707webJ
         xslg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=C9ppdFSYaLs+IOTOU2YAUN6bfMNvJfMQ0kIlzQx/5pA=;
        fh=ce+JZj+NMbYgJ87kgp7lN6xVKCq8kMNBt/7SuAtB6T8=;
        b=LlaEclLmv/J0j8yuSNlESduOs7lH/um2sL2p1Mg148PYBFr+HwipU7zCbBqAQI+8q+
         +Vah0yNWSRU6TlbU/642DlE5cM01wW6QndtFj/VR9U7li0LMCt1SjWKD19KQ0pIiz8Yg
         ekIzeyr0BpOQ/MFUyRDJimIKTIuDj6Vt5KwFzeasFXRbMTzSP07wsUfbhq7VUcPsDB3z
         IavnKnMPjvj67SIhOgki87OuKSQPSBCL7hJX+NVBCsXUvj0qtNqH+GLqusqwuxhXN+V6
         cmLvd10uAFtecOAC2yQBej6xhcXRHrVGxdEZkRCYYkPqSv86k2gOFcv+UefHX29M0/5R
         J0nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729611; x=1798334411; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9ppdFSYaLs+IOTOU2YAUN6bfMNvJfMQ0kIlzQx/5pA=;
        b=xHUk69Q7+TO8QL9FKBUicttEnD5sXdXBy8pLmP6ybObQR/1rXYAS4hEZeMqGjinrnz
         g9CNLwHFC8+/bieRIYHOly3oueggsmA0PdqvNFhmqN9agzrc53MJPG+1g6I1Epc7Q+SL
         Q1lVtAClIpQKN9q8jcabutUnJTRcsiNgjHMeCNuSIJS6nwEJNeyzNWDeh3Jwqu7PdpCM
         XQ9GvDceQEyCSvvVoXlfDFPXlxeBH2ankHAAQG0ghNaCUrb7BasAOtZqINPUHNOxz4HF
         2mqRaKsZOOMfpKaJ9MBpGVFAkfigrx4d2RATWb97GR8RLJ8Yr5Ud8xArBXTmpvOpnvC1
         cKjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729611; x=1798334411;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C9ppdFSYaLs+IOTOU2YAUN6bfMNvJfMQ0kIlzQx/5pA=;
        b=gPOcJYM+6TBKoMeUQmvD6AqSJWehqotpQwfLHDiodu/vNRNa9yCpBQ+hoxqiAAR1hm
         DrFRTgaJCFROLzXSP+yQ6+0Wwd7e+mhCDHH0azzkF4Rzrxb+Aa1gLHOU351kP1T/ntaF
         fznLrMccCJkaPujJEpTyxkQ72nSR1GMqqhqlaR113yUwrYKrEPr7/jmFnnXX9lOIJrqo
         dphFZ/0IIQ15Hygvx4A0kCCmKuNiI6vOsO4iutHct18M4rVs0J9eVX24fOzzc3ODQQj4
         TSyAn0cecUyJ+5wjJB/rzsmZaQGBvIO7sp7wDUXZtwj78nBd/zI0U5BbytzbMTq5nC/6
         kfLg==
X-Forwarded-Encrypted: i=1; AL+hErHpiNWhslP3JdYIUg/gOSzoHjkb/RHnFpO8TcF60+dKE27mTdYQ6OsZBMieDwiwEFM10rspsrgQ9jECZKA3P9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs3zvbZVHvDq4mUKodL+UXvJnbB5dEupJzjS11wb0nhUwfAVLW
	cd6UJFt4wwHK15GyJyKrMsNQDBwc6QovBUThs2k5ZaP90Goumt7Wb85VtjTtF4GjoFCQWG62qnJ
	c36jp2arCBCTkesgDcsE4VS+gyqvnSnU=
X-Gm-Gg: AZFdTZe0SudwkIK5UYxGGv4QBI6AlnWWx5vFBx7sYDH0/rMbzi5WeNYItpyFmwk1TcR
	sHdpxbEoRqWEhepcWK5DkyI7hXn9bnLcRURbmIsGe9GaScF1qIPQDpJF9ENrRufyvqQuGq2DYwK
	9JHcpXa+vjildM15BESYRNDbtnrEDw9EEiaLmV5QalGXnWiKQf/BzFqEV/057hQln7A4Fb6Ukkd
	kRm40B9A84F4cgG6vuEXQIpck/Ae8rtCuHUPar2Jlor8LrIWH6fLcTMBMEUHg+YDYa6oWCLWkxN
	ejlBOzn+WaD3fcotn53n7EdXhrO67aaqFRwOb4Ee4qeQBK0a8oqgXs7ENoviCfIM/elUnAP4S+4
	XFcqEuKpgwR2q1/1dZh8mkugSadWCN3z0nf5wEJR7DZYPvKzU6kspP9v+cqtGhC8RLS9iySrc9S
	Ulb9pH
X-Received: by 2002:a05:701a:6983:10b0:1b2:42db:8a1d with SMTP id
 a92af1059eb24-1c150e6c42cmr3033138c88.29.1797729611467; Sat, 19 Dec 2026
 17:20:11 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 17:20:10 -0800
In-Reply-To: <20261217-btintel-pcie-ptl-0-1797493497@gmail.com>
References: <20261217-btintel-pcie-ptl-0-1797493497@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sat, 19 Dec 2026 17:20:10 -0800
X-Gm-Features: Aa3M54rZv24WEB8JFqYJ9NFkNc9zIs5mxw9sTqHOrCIf3RDom485CNMZVZwG9Hc
Message-ID: <CAFJmquBp901YvumKNLXRa0EQQmoCpVnsdoy5-SkA9ykRxxTXPg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Bluetooth: btintel_pcie: Fix PTL DMAR MGAW faults and
 enable runtime PM
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

Please drop/hold this series for now. The Sashiko/NIPA review flagged
several valid issues that need deeper investigation and rework before
resubmitting:

- Patch 1: Clamping the DMA mask to 32-bit globally affects all devices
  in btintel_pcie_table (risking ZONE_DMA32 allocation pressure on direct
  DMA) without yet root-causing how the 48-bit DMAR fault address
  (0xd500ee910000) is produced under VT-d with MGAW = 42.
- Patch 2: Wiring runtime PM into open/close needs proper handling for
  HW rfkill wakeup from D3, D3cold (_PR3) power loss, S3 direct-complete,
  concurrent reset_work() FLR/PLDR and threaded MSI-X synchronization,
  and avoiding pm_runtime_allow() in probe().

Thanks for the review feedback, and sorry for the noise.

Best regards,
Qianyou Wu
