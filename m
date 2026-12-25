Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190485;
	b=Q9GiFB/x47O4MRaHLVOdCz8XbGaL8lkcyRiLpvRSYilB2ABYNb+bqbrJJZuVtx3c8wcz
	 gTsKfft4E07qkTD8JOpENaGdK9AKD+ggUDAFwXWRm/ze0sBs1OoNt0mf2FOkqCWvsCdFL
	 Jp8nOmkWyh+DTZZrK5z265tZ1xoSkgyXZuNTy6xcTyGiYbozzXI21U27dI/n//jTFt/rl
	 Dukh45DEgFFtd7m4IPi8xhe9bwdofY/Mj9vekCko5/9JjyQMiGgbBdt581Ir0U6cEv5tr
	 itRUKVXNlQhgd7DkodIaWhwiTWuRzH6F0zMdXiucF6JFN8QK59QmttRcWqrW7uh9tkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
	b=alnpHY2Nufc1GkORcPLOxgcrtZp/rMg24eE9K6h83nz/pQlYVQX+iCHpt9Mg7rXmTCUo
	 Gz2SJLS13d19N3pqmU1jQ57bXtCT9Bcwf65LnB7jM5ufYRO4mhg8iAdJsRJ/wZU7nW0qt
	 8QdV8iltkaJrsFUGGtBnFMzBRu/S5oGTkBQlehomto/AkE3CZ7WbK3IhakzvZogWgkAWR
	 2wtG/kPLLZ/T8/7/PvtOgGm7G/3alSCep9WGUM1xdfoIE9HwXsc6o4dcXs/m9GdKlyvMQ
	 JsbTj1TZV+XmlQpUkpadQmKw5+idzgg44kjIjNzNOuquqpy3ZX6U0CkEJG8wXuROX3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htJ9hSeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2607606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 09:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2607606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htJ9hSeL
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7bf894fecso38057147b3.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 01:21:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798190484; cv=none;
        d=google.com; s=arc-20260327;
        b=O+9VosjMLn6aL7O1V2LfNLQ6mzNzDtOXGUsB6BvRphoWsWR3g5Kj0unI97KcN+pP+v
         6VqINAv8Tn4T63C+OSBibDSWkzyOK8kEwrdk7cJEbm1vMAIAE9KWgqwSQsw/9ui5z47z
         +37n361V8fIpQ1EyiJB4wwmv0pMUWlURdJRa+qOzRjPVZQpIlE8m7b3dKxw7FbEhqhS7
         kXQpwvQ+Q+lvCLmk7pYt9Jgr4BC+o92XA3zxUXrqRYcWP5UiHLSC+w1fx+v34o3XVBjk
         VsLkVa5u04jC7iQC+RGKaCBCYQrWoXwkH3J0zXwXKtHXsA7JLwA+VMg79WYCAzS4PWDX
         SfRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        fh=YVTvGH/6lQxTvJSNKNCMgEoVrkNgQms3bQxgpKpsHsE=;
        b=mlc4Gb43m8n5Z2syGBNo4tm+EtgIZIsw1hxauJ0pZyMFvbY+sdOpmzpc6PbHA1Q9Hv
         jsRRMXOY0MW0PUKS7YFfWgifRhn+jsCaV2KWKjRk7pldcV6y2hARGep8hpS0UNUUwhJU
         O0HXhudhwfqtslUN6d0+G+qelzg0a9LICxS93BD+eecx3NsAXZkAVf9XqHAPA7ptJMNH
         qSDHPfgaGaOZoU8uIhJgYcEGW7yUMZdsM27jeYiciAbT15Lx+8IjCm320yzzR4QqJeZr
         UNhuGV3c2HeiUmKO64YUBIG9xhMMM9ITFvRra3TeRj9qNZpKnJAQv6PoIFtFhzJhFrMa
         3qnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190484; x=1798795284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        b=htJ9hSeLCgYZrV40fmbjFLibhLw13M6C4Rob69i1mzvujfdFFgzjfG/Uh4XefN1AS1
         zhauxho+9NiNQhva7bQJCn+R2gC3KaZSBzFkZc/Zjm6YmktvytYeM0ZK6R12Ml0r5rw+
         28o00u5j/rUePZaDTr6AemkJ0QXNqoN1zvHhWpDH4CmPa+oxjTQa02JkDz1zyXiW6xLg
         8QMyTeVPR9oj/Tjf9MQZZ6nu47FAZASqqj2zvSMbAlY5e+VjmxBi8afabKF6SYGs9GXH
         bWGxxCm9iGCBmQ3tM+OhBLEpozPYtFhhZkOnEQMSZTX3ZhtcyatnWc3NRuGQxyPipyQh
         UozQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190484; x=1798795284;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+C2I9N+NxOHslU9PXUJt7VOzMgBNYIQ5rmHf9oHmIDc=;
        b=1DQKgD5UQhCgJTAMtrFsCydLn+QM0CXWpzybKKZklcGUTRAAluegqN4/KLjqZjLSjj
         yFa5ITpMlty3JKHixkWoNzrJ9C2UzVjH/H4g9DqmJq/WbdTG067DSyIcOHlVZeA35i7Y
         wy0htDlIMGzXTEcSkvbVJY6elNttQ7tWV52Lt8vDUB5L0NC84fyy8/IR4/o46AV0ahAZ
         q4xo+aqPCg1zplptsXUO4qtMmIBf5mx+XuGCYUvrY6EfEF4a6C4cF3qez113TKtHCY58
         mlvhMs3fzkEWgGb+5TSjK7tLzu3CVIFfoU4yvnlBmY2VJPhCLB2+CKh4tAfQ44kFzab/
         Vvgg==
X-Forwarded-Encrypted: i=1; AL+hErGFZ6Zgv6FUZe5BG6LhT5ncHGWjmmxj4cXz0CNudsxjZqIbEDEONVavzabKcjhTThM4iKTBAZ4qXRSLRq8uqJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdtmYTeacQJDom7RKroZHQQWwfbq0TQUrTI1apGnD/tfcyjYI1
	RolJ5jgXi4pltbXhDmvZiN6fs92dWZipGhExf1KIxrXZLt+bQcRrvQkKAWP91XoPDk0KPa6HZMQ
	27d9lxGDzduE47inRz48i4ZC6Rhyhx64=
X-Gm-Gg: AZFdTZfaX/Dp0xiQNPK8CN3zoYqDpHlsoTgnsfi2UgXQRmLySj3D8ho2IK7A31R6p1X
	ERkhec3RBpPspnf5kYVbWysHF30XMehzvmYpNdMI5XT1mbRol+V37Hnkz3l7sYlQY4Q9AcNlvwg
	x6fiZLKHsq+mF1Hlr6Bn5wh7J0RJE17bM/0cLgvYLtLGUnMjy9Ze2vGvboKjGzed1nM3EA/T5Ye
	/OlWR2qN+chOx6hjYQpIApzNX4zx3H3hwhsy/hdCbjzV1sFVcSfHTxkAFNrqfvhyVmhvq8Ffbwy
	yEvy+Cl5yj21KZMsLdHg65y/Xmg5X4Jja9rqc29Cwh3fIahDq7JOtIBAgUVDxSBtcqA5IpBXS/u
	YHWwWgGN5aC/CGyb66+dGN2AysZG8i46l6z5pzJuWLBjUjI+PVvGBNU3rgLeyjfxMD8BcH/InvV
	7H
X-Received: by 2002:a05:690e:4197:b0:681:f9ec:9af with SMTP id
 956f58d0204a3-68208c0b13bmr3421988d50.29.1798190483790; Fri, 25 Dec 2026
 01:21:23 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: amr 313 <amr313ma@gmail.com>
Date: Fri, 25 Dec 2026 12:51:13 +0330
X-Gm-Features: Aa3M54oe33CntElQIk_qRh1r-yGpUKPFexE-OqntnoqJDstYn1gnwayJzl_viys
Message-ID: <CAAtUZAAg3Ypexpifwi7LBg85WgjvcRz3UCz+LBBhuZCsWR3VNA@mail.gmail.com>
Subject: [BUG] mt7921e/MT7902: Wi-Fi stalls for up to 141 s during Bluetooth
 audio on 2.4 GHz
To: linux-wireless@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, sean.wang@mediatek.com, 
	linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

On my MT7902, Wi-Fi on 2.4 GHz becomes unusable while audio is playing
over Bluetooth.

System
- Laptop: ASUS Vivobook K6604JI
- Wi-Fi: MediaTek MT7902 [14c3:7902], AzureWave subsystem [1a3b:5520]
- Driver: mt7921e (in-tree)
- OS: Ubuntu 26.10, kernel 7.3.0-23-generic
- WM firmware build time: 20251212032127
- WLAN patch build time: 20251212032046a
- BT firmware build time: 20250826211444
- Bluetooth headset: Soundcore Life U2i
- Link: 2447 MHz (channel 8), 20 MHz width

Behaviour
- The problem does not occur on 5 GHz.
- It does not occur under Windows on the same laptop.
- While audio is playing, replies from the gateway are delayed by many seconds.
- Latency recovers when the audio stream appears to go idle, and
degrades again when audio resumes.

Measurements (ping -c 50 to the gateway)

Bluetooth off:
  50/50 received, run time 49 s
  rtt min/avg/max/mdev = 1.703/14.565/459.419/63.853 ms
  Most replies were around 3 ms.

Bluetooth headset in use:
  50/50 received, run time 205 s
  rtt min/avg/max/mdev = 2.176/16391.126/141253.722/41546.437 ms
  icmp_seq 1-5: 137-141 s
  icmp_seq 41-45: 21-26 s
  Low-latency replies in between coincide with pauses in audio.

A similar report for MT7902 with A2DP on 2.4 GHz was posted in June 2026:
https://ratatoskr.run/linux-wireless/2026/06/17183065

I can provide more logs or test patches.

Thanks,
AMR313
