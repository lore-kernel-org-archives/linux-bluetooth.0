Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400157;
	b=KWlYupdhiYWPxbNoZMqKSSB93+AA0TqkVGpMTXZ2dtM+PX8omu92cwy+oEfpZ2U6DP5F
	 zcEfo2EVzIX41nA2aBEdz4BjbHZJRbQ0A1W0jJ9dHqmd8cm8MpbQwZK0hNSnrA81TWFSV
	 xL/gcv777y/mUE4p3q+HXLpKsMDjdWxMvbeD4fk1OzWOMyLm/0bxGhBwmUtlwiUIxyMh5
	 hp20Y7ol+GtSkxUMRrJhdC469biL8puvvnniRnhDUZINg6PdKnAdpQStpQ/6Ds7byWdwh
	 12jMjf+eAE4pk5pquEr4XhBVeSpj9p5aQNqWxGs5iH5XCdfbUyn1Hpp7QyrNYvJtthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4pE/Y4fwYOHh6UAlP+uzmJ84+O+h7elLI1pPWSkn0/M=;
	b=5WXxAPpEnpd0BIXT4ltA61yUrGXGQKVv1MU6DFOyzbzLrI5ORvBcEeLpfrIYhcJaD2kG
	 xb3AGxD79G9cSuUWs+qCsXt32LTa8CLsSq+vjmXYCyBUSOE+kbwUT6GlNjwi/8m47uQ+c
	 FSOI/Lhd9GFYVAvOnIjbBUm/pfKKNNvVAr+IVp9nYW738RanCNkJ0ox6bwWH/GGHzdY6i
	 ZKzVYgpOt9T3suhEr6kevrtK9iFTWoAuVMB9Sj2PI02qkF/9YXlf0bvzIDp+MZAKLkdVs
	 +FvSOPNCzmmiXVmN46e6Hwkit5Ct4zGGgHdSxoHozCqBJ6jwHMhqa/G+F3YGKkX4dwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdfmJZZe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E91606A335
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 16:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E91606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdfmJZZe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387504e1934so1198341eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 08:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400156; x=1797004956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pE/Y4fwYOHh6UAlP+uzmJ84+O+h7elLI1pPWSkn0/M=;
        b=VdfmJZZedE0OYpFEZDgkLDRTBlyh9wrihR+TUbN/2Kb0bW+BSa/iKF9wL67KAuSavS
         Queq6MPMFMQj4PFUwpKLU6u8/UL9wlxk7x1pffwlFOzi1j4beuf/FsnMXUcNUmvVG+gn
         ZdMnUonXsZcuHEur+XUg4lJS5nhbqmiaavTPs1wmktQcJYpfYXaV4WIw9kczZZa2NIeE
         6OmGA+AOQXdzzmrmtQFky4qUewfjnutjWOYG+3X5e7hp8GgMx23gG2z2Ov0rSkWVAony
         BIpHDjep8YMf0hLpIazhHljHVFD9V+6XjIL/4n1iCzSZ4D1iYI5RiBC1oEp6TwUptWGb
         /CpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400156; x=1797004956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4pE/Y4fwYOHh6UAlP+uzmJ84+O+h7elLI1pPWSkn0/M=;
        b=Y+3/mF+k+ZQbO57se+Lgi5YkFddETZpHwON+u7eVXzyWYkqwLad53JFuW6Ab5sNNaA
         SAGQDLdOGNZ3F8smBYzUQIxe1qNmlpm6w94b7kPfjr0qmy95FMnvJ7cW9Kpj5yQUzVEm
         1Q9tB+q1bbgw1EPIbpv3OK63YG5LO1kU72KR2UtEGir4Fivm1xdceMCs4p+2WDkA0K3U
         2kiKNa9r4B+ckiYg2m5nB8Z/GImHXp/pui4Xk+VNSgkEZbcwl8ybbPD+Fg8DuJbrS0ZW
         NruuV6NaLoBOFGhAqJ24ubhKq5kM84hqCXbG5OVYYZoiVYbaxibjmzXpd1FfV9aWiog9
         WnVg==
X-Forwarded-Encrypted: i=1; AL+hErEq32mBAhhbyUTSuWzyHm5WYO/oUIVjYeelv0/jb9iboDqGcuBFSPtU5T9mIbmtmjMIIxj2q47igNtXLV0atrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHduv8NjqkP3Rvl7QSLfgN4jlUstIfXGfOp0yQanvROAHyPgyeu
	IkxjuQRmLTKvkXp+6SIrS7XE4xO/BlFa0Gbt8HPzBAwDYLHZ+qCBgJBf
X-Gm-Gg: AZFdTZccn3tU8N8YhXy9KI3zSLUG9qf92OYC2t9IHAMimbuJrz5XQkABYuWyfXlMeGi
	2YklJ94ediP+x8ZIMvPdWRS8WnsilQ3yKX1E6sfqzNh2B+lCxDBsbWB/Ou7jahkghfquzcWBlyY
	+3wN7lNyKpbHVCyEOBEPsoZA02Oo6YxrH/9Q1LcH55iK6owfiFoQcGuxZ+DJZVI5jtUV/SaBWhr
	nFEmS9vKkpY1eqNGhd2YVFOdNbEd5/VVGX0ohCMM5UbQyvj+ZLnbhZVGTg66qsF6U1ZvS+3HM9A
	U9veq3u724xJniD3g0PJYJdcn3Cja1WcBr9WlfiuLjFW7GwtsX/Gy1xvcJrDSOkNzozcM6McnVq
	PiJ2BoLlspBWPWMgK7X5Hz8oJn5SXtATeG2wLdvRaCxRySPkd+pHjnUPolgfVbFNnJ/7hxOdT3u
	zrEjjpi/IkiE5lmxvGZgqGwptn4+EAJuoOxhvOYIQmUWNrtxqbU0ik6tWzojrm2m49/lK4lcN2n
	EHNTds+ihz4lEXnNOWlIeWqsnpwvw4OkBnQpiyvCjYSsTSa7dc8O+H+pDOgx1uzCXIflOQPT1xn
	A2im3D+MT32JWR1/Lk0cjWQm+qJW0UmJMkQ/G7AzJMV0UNN4+BfCON5HJ5aMRKQWvMruVgaPsjg
	=
X-Received: by 2002:a05:7301:d18a:b0:36a:270:ce76 with SMTP id 5a478bee46e88-387521b6831mr2424195eec.33.1796400155607;
        Fri, 04 Dec 2026 08:02:35 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm8801152eec.9.2026.12.04.08.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:34 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Kyle Pepper <cochcoder@proton.me>
Subject: Re: [PATCH] Bluetooth: hci_sync: Unfiltered scan for peers outside resolving list
Date: Fri,  4 Dec 2026 16:02:29 +0000
Message-ID: <20261204160231.855039-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CABBYNZLacLbzyTdMe38zW-soErk3BpP7Fm7zqik7PF81bm=Fag@mail.gmail.com>
References: <CABBYNZLacLbzyTdMe38zW-soErk3BpP7Fm7zqik7PF81bm=Fag@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Luiz,

On Fri, Dec 4, 2026 at 3:23 PM Luiz Augusto von Dentz wrote:
> But we do set the flag here:
>
> /* Set Address Resolution if it has not been set the flag yet. */
> if (ll_privacy && btd_opts.defaults.le.addr_resolution &&
> device_get_privacy(device) &&
> !(flags & DEVICE_FLAG_ADDRESS_RESOLUTION))
> flags |= DEVICE_FLAG_ADDRESS_RESOLUTION & supported & ~pending;
>
> So I believe the bug might be in userspace; perhaps one of these
> conditions is not true? Note that if we set the flag automatically in
> the kernel, userspace setting `main.conf:CentralAddressResolution`
> will lose its effect.

You're right, it's userspace, and point taken on
CentralAddressResolution: I'll drop the kernel change.

I don't think one of those conditions is false; that code isn't reached.
It is in adapter_set_device_flags(), which bluetoothd calls from
add_device_complete() (devices on the auto-connect list), for
WakeAllowed and for PAST support. A bonded private peer that isn't on
the connect list, such as a plain GATT peripheral with no HID, goes
through none of them, so no Set Device Flags is sent for it, and
Device1.Connect ends up with the params the kernel creates for the
explicit connect, without the flag. Setting it by hand first (btmgmt
set-flags 0x4) is enough, and since Set Device Flags creates the params
when there are none, bluetoothd can do the same before connecting.

Checked here with stock bluetoothd 5.88 on a kernel without my patch
(Raspberry Pi 5, 7.4-rc2; an nRF52840 with LL privacy as the adapter; a
CH583 as the private peer, bonded through bluetoothd, not on the connect
list): bluetoothd sent no Set Device Flags for it; after the bond the
kernel added its identity to the accept list and scanned with filter
policy 0x01, but never sent LE Add Device To Resolving List, and
Device1.Connect failed after the peer moved to a new RPA, and again after
it rebooted (le-connection-abort-by-local). With the flag set by btmgmt
right after pairing, LE Add Device To Resolving List went out with the
peer's identity and IRK, and both reconnects succeeded, encrypted from the
bond.

So I'll prepare a BlueZ patch that sets Address Resolution, under the
same conditions as above, for such a device before Device1.Connect,
test it here with the same peer, and send it to the list.

Thanks,
Weihong
