Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797650782;
	b=Rap7vM0AkJ0LYb9cgWQM5ihREDamKCHLCsHNFRDL6oduW1wIOmhUxMERt+xmzsp4SWoO
	 5JIEYPAhI0cL1AHly0PhjHnoRmE/4lcB1+IgJiYiGajSHymVxfb9iPd5WgV7DoSZgxIEB
	 PiPLB+J9U9b51SFRq9ZAZKEr4Cn16CvBGAr82fXHcXyBC/FJ+jP6BjvC+/4i8ixefyZi4
	 qMVl1YZjuU08idjBajlt/jjkWH6tAFX76N2yWayRqfXquKsFyxATn4LcjacAuC2AdNotq
	 uEtAy/T8w+sFBuzEz/64+c/Z0tPpafMw9E5syf7z0opb5CBrOdl/fx2a5TF9NSsVFNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qZftdvBVvTNup9sWwY674Y8yoGRMSFuIxSfu2mlb+7I=;
	b=UeEBKNpTe5yQOZLwa1iIST/0qh8ndxeZwFGOo8h4BtqLQhCg2alT0SBZf3Sq+lHNCOiY
	 Y9NWbTVJE/idYqHh0xWZ4dq5a4jon7KQlHZL9UhEIYZwZcutPMSYK/kubBFfrl6ZX8vDw
	 Iq1jTY1Yd1szhr8KGmNB6neZFvYodBJ1b5YecSa1oki+G9Ov9W3cjy6MeufHftBXtkaq/
	 EnlalQ3LHbpNUavvaEJn4gxxPvmrdnWuy+voVpJl3Kf8d8PdzJZHonIbqJEDGf+oQMpGm
	 PEkipBAm0AhFTQnLXYbmPO2ozWaIGukvXIsRsApR7O/F2zKLIHvHXgdVu2i2lidswgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfsAkJvs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DB9606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 03:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DB9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfsAkJvs
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so19413965e9.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:26:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797650780; cv=none;
        d=google.com; s=arc-20260327;
        b=nfmOiS8aZLxhrpTpacLy6bCyRb03iHR4hVKZve/NZ9IHBbCUATwA1UdMPgZ8uoMv65
         qE5yHI4EnEotZEAQLiC+wf/1O8aX1ftlQ/SLw3M5ZPMi63vPn+Gs0UkVmf4tAQmDGJtw
         hTxqETWMDo2o08u/ulYungO4Qh8TNjeQgHCENGWM5e+6+800+fnGAjDsrx9tzf5VfsHD
         +otOfmGw5ldkXPMSxr4+paJ9nOiq3slECps5xBweVbtbd7d7CXWqirj2AOw/N6MzMkIW
         7SsbQzztpe/SpGDrOFBtx+9fu87nwQ0NyFRWmRnZzi1nnk1fcMFFWciuaI/Qo6UOQBkH
         x1Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qZftdvBVvTNup9sWwY674Y8yoGRMSFuIxSfu2mlb+7I=;
        fh=dpbggbjnp1q4rw3yHm4M+kTI7eyWdrkCKP1Fp/RizCA=;
        b=IIFE5I/f9XqXAgNfvTQyUZnhWA/6X5xGRWQWID0j29gndc07zy0vUMrW7ttEggL9Ao
         M7ivxI/2Pvmxg5zaxIBRBRklCSFgKqZ6AL7+mqS6qW/swTLsKLEYnF0OaPydl1vJvSvL
         shDByeR3JzjK8LHuAVRVn1iea9aVm85EV1a8hE0VGXt5jyOCHonluKGuqcmcjy83hf1K
         83W9bCxlwb/NyDYk/Vfb1cnoFRNLT4+ECqX3qOYyWNcfUb2afjHH8+CUWIO+MMtyYo0G
         0UY9Ciq7gKjiqxttdcN2qMejfMdeVdiuXfJX6Qlp7urybxGZfY/Z/9JCB4YAdKXgJ1Sz
         Ie8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797650780; x=1798255580; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZftdvBVvTNup9sWwY674Y8yoGRMSFuIxSfu2mlb+7I=;
        b=AfsAkJvsKm9IwLSSvtWyFx4UHom5Ba6R7pkug1yCWAUonC9ozrpSKMYHICnypHWudA
         CLqx9oPyTmZpU6f0FXMqEHGVjAloLthbDX6ajkh9n+/gOVJio6RbgtFdAOnGFocsKHbJ
         xZuL8Lc1KXnKLPXI9bc912Ym1n6n7FPBq4olKDL8e7FSLc2tN89/4mKZxgFXBigBCeBn
         mTUYv27Ct4WbyzdvHtvqXBf++L3cGKjNwb+0mHnLAabzG9Qw5rm/asNZv0blpuP0IxTO
         uR0Wpk0Mc2LPCfULScgdYb5+rxLsog6Vzel3/m0S9F+3TYNvx0ES3qRVVxMpAQIioKLt
         rK4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650780; x=1798255580;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qZftdvBVvTNup9sWwY674Y8yoGRMSFuIxSfu2mlb+7I=;
        b=VNCh0c+fiDYvckIee4n0Es41HrXdICBP5g8eObjL+ihMnctZ/jXQKSV8hN7EW75w9i
         bv8djz2dJJ0BygQ0z4brGNvPyq6+NczO0XOtZ+7pDM66esXb2y0lKJca0RpS9UpZutSH
         SPXCc/XxO+PdAO6AFNSIP/YnG0y/0U6HjzBTSBD/DbDoNymNE6TwoWUVBvVS1u5CVJRK
         W/Wf2KDsR3YSGavWODrRSmykJkdw8vBToSgjCk47LkyiN2PRX8CimUL/ogXMSNf4bf2b
         +Pbz6vGNsjmK8f7YNfiZqTxd7VQGtasYhPPrX6rRm2P1jtmkh8K+cGckOKJfmKux5N6/
         8DRg==
X-Gm-Message-State: AB4q+uEZEJfyCySfey9MvY+oydHlxq4KhoCXelMCtB0i91BP2cwNtPZD
	sLk8b1FE/r4R462mC0e1Us0IqRhYl5VEgVmf+z2ecVTBa4yBwAJFZQNHNDsKRZX/V645r1rGNdO
	cprv+jbxxAIlaN8r0S4Zhxqo1yUuZcBHb7BUF8K8=
X-Gm-Gg: AZFdTZeNvxYfzpo+DH3q7LbqfO6B6yCR2K+ZsCM4fo60lN/LSKHa2S1qpRlg6HpSj/A
	/FlmNMb4/14eTW4Rorow48tsU2TcXRcsdpXx0+Cc2QkWVeOFWPkdfkzflIpx8fd6IMLcybNEm0r
	9nhBgnU/0IMW4VhozSW4tjfLgageBGE2O+KwnzuQRMRQHgQLqbVxgfIiY16gZamWEzAkHZkFI2v
	yU1Tr7g9uL2l9jq//EJg0znaeV/Y+ffnYn32OaUWtoZMQeadcwygIds+p/k8ISi36xR8Jmi/hAP
	Qy/VHOoUSXLOT4xysNkBi55IuHeDn/yj4pEzgylBNdrWsL/Z7Ez095Jj6XK0PHXsFAMAUdilEgt
	s1a1L4VkzjBPGWgKy3xDVipOAli0N8v10B2HKOlGK5mbBK8hRPc4j7LDl1ru15OjSOzOEiZCJ5T
	deKgj3yJ9izggUyg==
X-Received: by 2002:a05:600c:3f06:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bdb28c5880mr2329975e9.20.1797650779847; Fri, 18 Dec 2026
 19:26:19 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAN3prAt9z3AjuE6yXdE2yqJ9Z7+SdoCbEDMMSH6ftY3-ELmiTg@mail.gmail.com>
In-Reply-To: <CAN3prAt9z3AjuE6yXdE2yqJ9Z7+SdoCbEDMMSH6ftY3-ELmiTg@mail.gmail.com>
From: donggyu lee <pqzmggg@gmail.com>
Date: Sat, 19 Dec 2026 12:26:08 +0900
X-Gm-Features: Aa3M54qWUBQZ2_j-70tKoQC0UUGozNn7PPCldXcSR03g4BOfRoXcQO5013qJNHU
Message-ID: <CAN3prAup=z=F+EmSzRPHk2Vv26oe5nqgWyggAGEZYPeQJN5nBg@mail.gmail.com>
Subject: Fwd: [RFC] device: BR/EDR connections while LE is connected and PreferredBearer=last-used
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

I'd like to ask how BR/EDR connections made while LE is already
connected should be handled with PreferredBearer=last-used.

Setup
-----
- A dual-mode Android phone acts as a HID over GATT keyboard. HID is only on LE.
- Pairing over LE also creates a BR/EDR link key through CTKD, so the
host ends up with a dual-mode bond.
- Tested on BlueZ 5.85 (Ubuntu 26.04) and upstream master ed0f6f1b9.

Problem
-------
When a BR/EDR link comes up briefly while HID is connected over LE:

1. device_add_connection() calls device_update_last_used(dev, BDADDR_BREDR).
2. With last-used, le_state.prefer becomes false and
device_set_auto_connect(FALSE) is called (btmon shows Remove Device).
3. LastUsedBearer=bredr is stored.

The BR/EDR link carries no profile and drops after about 5 seconds,
and HID keeps working over LE the whole time. But once the device goes
out of range and comes back advertising, the host no longer reconnects
over LE.

I found three sources of that BR/EDR link:

1. Reverse service discovery (SDP) after LE bonding.
2. Device1.Connect() while LE is connected: dev_connect picks BR/EDR.
3. The device itself connecting over BR/EDR. This still happened with
ReverseServiceDiscovery=false.

Simon Mikuda's series "device: Run reverse service discovery on the
bonded bearer" covers only the first one.

Runtime vs. restart
-------------------
After bluetoothd restarts, the HoG profile probe calls
device_set_auto_connect(TRUE) regardless of LastUsedBearer, so the
device reconnects over LE again. With the same stored state, LE
auto-connect is off at runtime but on after a restart.

What I tested
-------------
Skip the last-used update for BR/EDR connections made while LE is connected:

 if (bdaddr_type == BDADDR_BREDR && device->le_state.connected)
    return;

"Reconnects" below means the host reconnected over LE after the device
stopped and restarted advertising.

    Step 5.85 master + change
    ------------------- ------------- ---------------
    Right after pairing no yes
    After Connect() no yes
    After restart yes yes
    LastUsedBearer bredr after le throughout pairing and Connect()

Question
--------
Since this changes a designed policy, I'd like to ask which direction
you would prefer:

1. Ignore BR/EDR connections made while LE is connected for last-used, as above.
2. Make Device1.Connect() not pick BR/EDR when LE is already
connected. Source 3 (the device connecting by itself) would remain.
3. Keep LE auto-connect at runtime for LE-only auto-connect profiles
such as HoG regardless of last-used, matching what happens after a
restart.
4. Something else.

If this policy change is acceptable, I'll prepare a patch and send it
to the list. If you prefer another direction, I'll write the patch
that way instead. I can also share the reproduction scripts and
btmon/bluetoothd logs (with keys removed) if that helps.

Thanks,
