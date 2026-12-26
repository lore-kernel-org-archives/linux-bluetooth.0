Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265803;
	b=pEsJgn6uW1ykTa6O/9rXHeIMssBPePAQOB3EiV9ak2eSepoIvDaG3x6OGF9b9YimLx88
	 i1VdKThERgpfHbOCmnSopxEs8pzN43q+8QZ8QK6aF3R5/TFjZPjyzkhygBLuMmcfOX8xu
	 5zlfzI8e2D+YQ+C/fmpRbxYgfwm6fu4oE+VVke6jNJX4xoLLmn1Vdttazw84iU99aIBNJ
	 cPCYqX/vhfKqnfgHfGseFlTZoYdnxwty14PQDSlLLUM4nZL8aK539ruE7gCKgMGJ2zceT
	 pAlxz82VsFPOBaeNCLYdrO/3f1lVTbpYf34UKY2fgXkTgFqWhSTRT322P9AZJQ+Fe6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+hcFl9WGt28wgmpv3B/+aO7d1m4Y5jmNkRghBPyvKC8=;
	b=HKjySRJCkyLpxkKyTqjvcl4TTFOMEm0BAd/uq9I8QRp37BItsD24QgzeHX4/y5tSdxQJ
	 bBPJs0RPfEkKV0rQT6bfwFLg/0qz1wdiPGjIqIzwRiiC1vKpPHe3iIWhjUkGM1XJXGMeN
	 YCl1Uk9ofiUHhgW09hBF+wfI+jzuvIGl4PCjQNEPxNXvlMEmnwN8KFtoL7kGUsuLiRf9I
	 wWzfcS1I/m7famDfu0WujMzincb/GpqM0i3GHgRIlLj8HV3TJsNPQwQbAmeRnBux+slM5
	 Wubh4vu62UJt3VryZGfQ458f4t5bzdj5n1O9vIqAC4ykKT6O6CmtCPEpt+BZQ2t+xBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6klmZlZ;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA629606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 06:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA629606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6klmZlZ
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1744332a91.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 22:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265802; x=1798870602; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+hcFl9WGt28wgmpv3B/+aO7d1m4Y5jmNkRghBPyvKC8=;
        b=w6klmZlZxLYvhogG/8i+Gx5ALjmXuUMUE5LSXuaSCPivuXPskcq+C8XP0+l44zTqEn
         unPS4I8iJARfqzi2aiLBpFfbr90Me1HhZUFgo2OVp8hnzhM8Th1pU+QcdNZgMXUM2jGN
         qHVARrzc8DI2ijqyDyM0+uttOcAcmLk+E0nAy2TW+fOAs7Bw7xqws155fWEipepLYYjI
         A3X9KrZC3B5l9X3fctJP+6AE4rmEmwsn0pVCGtHqrilkh6Jp79EUxy/c7HfNiSar9uDW
         8scWPv4iTQWD6VcEeZPX2mj2WPbKbzOcQ0+u/h1hViS1ow/fmUCR+VWVl2xPtaExso8t
         ZLVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265802; x=1798870602;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+hcFl9WGt28wgmpv3B/+aO7d1m4Y5jmNkRghBPyvKC8=;
        b=POsy6viSseH+mwllc6IbCnIaHtDzgt1DAyjeL6QFOb7Ct5im2M5Ehwyhmr01Z2uTZ0
         c3mvP7qvRm3kDKoHIDDVFhTLOfgTYGR/zvxX8snDngO7bInKs17ZKf+e39WG08YK6ETM
         ENzYn2nI3v7fPkWj073yYB65n/LWHnfXtUGAiAS95uqFtSY+SOedAJGATuIGsagVTKNU
         7b1lnz/3nAU9odqzFCF788EN3HEoIGAgDH1jMuXmapkezf+18mODqgVMgtB6kDwcuYOF
         5LLC3992FwmILELevDifxFeSlslV1ifvCp1GCPNLZ7Weos0TQQQ9rBwjZ3ptqDWyw0g3
         Ss6Q==
X-Gm-Message-State: AB4q+uHr50A47Z2LeOZgF0K2KevLlN5exdD/KldC0M5sJjNXqtoABsK1
	6UKgkxjnMLjvf03UK8Os2N4iYxZ2MzfTl/0yP6sQVKgxZhyvPgZPSqOk8MvFuw==
X-Gm-Gg: AZFdTZf/aVlU55g7EOcyPMcu2t4YzItOoSjbGu/Cg5QWohrwjrCM5AEHtR4Tl4RivAS
	yj1Pvbv0QeEDxlP9Nx0q1wyNR0bsOQIubbIA/rDAj7wxfncsjmkSnDBpn0+3mo9haSstqPjhKxb
	GO3ITM7jaFwaCdvV9MKGTwO8giHQywJdRAUygnAi73NbC87I0QfHQwR1T7a/z4CxU+rO9TOAu3B
	herZJbbjqj8wr5i+QYau55HwuLm03+T2wnvjKEJMvxsjmNPuOs39JC+mNa5kHHwhskCTHzNDf9a
	C5QK9st9yeGLWY3a+TA8TLVlNcFBK9UXjR42zrUNRZJ4igAYtcbv/v6YtbMJRWatiPO4+z7rSZC
	A6A5un1ROEES342l5uUqxZvA/rPbUQLLTj0k6Xj6UxSe9E72skhW3asxyMgZYC3TPz7u/OQEsr2
	xsifts//SJy8jUHSo1y+P7cZFLe6p+lX+IjneolQ2FkyJ9DMvCf46nM3AjJFiya2d8X3Qvl7g0a
	bmrrfRWJdtgeMlr9FWDgbB6sDkKqU1LjHq0sTCpRJP5pmd6GwgLZRM815VJGGEfvTUkROHTyfiQ
	6zclskXeQmIS7IJp3EaWeiFQL3MptsTc7OAilIYw+vxN/jYGP9H/sjnqgdvT+x6eO5LhGpdLmrW
	NLHXV4oQE
X-Received: by 2002:a17:90b:52d0:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3bbbbbce456mr10923862a91.64.1798265802235;
        Fri, 25 Dec 2026 22:16:42 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-136.us-west-2.compute.amazonaws.com. [3.42.157.136])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm31357413a91.5.2026.12.25.22.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:16:41 -0800 (PST)
Message-ID: <6b2f5bc9.c924b36f.3548c3.cecf@mx.google.com>
Date: Fri, 25 Dec 2026 22:16:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3279432276717359419=="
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
To: linux-bluetooth@vger.kernel.org, js.shirin@gmail.com
Subject: RE: [BlueZ] policy: Keep AVRCP connected while either A2DP role is connected
In-Reply-To: <20261210105654.51212-1-js.shirin@gmail.com>
References: <20261210105654.51212-1-js.shirin@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3279432276717359419==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] policy: Keep AVRCP connected while either A2DP role is connected
   Pull Request: https://github.com/bluez/bluez/pull/3021
   Created:      2026-12-11 01:18:01+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============3279432276717359419==--
