Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463730;
	b=3HrC+ucq6JValeKYoB2HPfwFwFnqfItluXsZdG1IZvL16PjkcMs/XqOkRrZsQbd7CEoj
	 pJFqfiwfj5ko6S1LSh8hLw/1+Z6La48r+syWcBhbjF9iSxvQOooLfwQepcIP5WH34pmau
	 MGvW9s5+XhPRY/BNLgrwkr34dpqqif/zXV6gbznNwa22x4oHPnEF1aE84ihgJw5CAvhCv
	 CsGRI5ePFE0EEw8QTbZSHqjbV3zHWfw772DorjipCd46oV6fW3eWyu4+xJa2W8Py1x/2k
	 lGqjgTAOS+swzvYM6ee06XlXH4Z2hgs1vlVJj31M8ddFjGOrpTlXtpdFozaC56SoV6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ba0Ht/odYkqDP0AKX4ueKIt5RWMJ6Gq1kj29mL1rUXA=;
	b=qp1WdMfv9Bg74u8aWrDcviegEZoPprj4+iTAsIr0OT6MZxG5K88+pZYL45JUptmBG3Yh
	 Hdg7VTTY2TMROKO72FS0E01YazxmoeDsE4qo+iC4ONozCMRIiZjFLyYr+jjOHmCLFk7Eb
	 k57dD5T3WijJl6C6wv61S4xoUypzmL3aYjXMpSybNnd83Hw74nhN9leLht8ZCMY3jaet3
	 QJTQj7zkYzQ69Styp4ZTuay+d76ewaqulPcunzIY8MNh4o88LNANbwehvsw22I4D+yroC
	 mNSFLMqg3MwQCYIfMKF0JGpsKrq3DB45RSLX80dds6NZ9henZ/rkBLJXsBR50bzvx/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW9uh6PU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55C1606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 13:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW9uh6PU
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-586dfbe4e2fso2938163b6e.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463728; cv=none;
        d=google.com; s=arc-20260327;
        b=UaqSy/NLAT6SWcdJP0RgxMrTlzPxW4VS57Ek+OBdXZdY/WR9JWR96ys8Mc4RnlrA4g
         oN56Rcza1JqXGaIqDzYlFOv4wFaf92oSkSqGDpp/THKMYnMsV/Q0QOvyA1dDhRpsqOuO
         z0gBkpK5TNmqptLKv9GcKyi3i7R8yqYFPzpOoyw/k3pgT4cjlI5OHespx28aO7tRU0Aa
         op7SFYvwSmPBLOfBrIUIbA055pzOeDQ3uKHjl7FqKwb6QEn/onmlySnNcTM8lNQ8/pGj
         LwYstau64XqdI7hcVe9Ido9x2p51kOLF/ECNxA6xrNgp8J7VraMZxEeSWMhwSJ7D2Qqo
         qc5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ba0Ht/odYkqDP0AKX4ueKIt5RWMJ6Gq1kj29mL1rUXA=;
        fh=zxn7VtLIW80SwE/lFXfjX1lgut/HAe56FuChUCH0gxQ=;
        b=kkEAF+rCjgyxENk83PpQTnEP5+DVnuy3/eAdV2YcXeE9axD76IZjf85vSW50JqlT7y
         NNSraGDXK5wdRTzSybj8dEz5fPBOS1n8VEygvgEkx8Jy1t9pFT3MGXlvJUsqHiJQbJof
         Y7ftVtQj2MoqbkW63mq9CQ+HVgfinf0Y5oKgt60Snq/7TPgUOVLMOenOXhnTYa/OHq3h
         OnBvpa+GjIhIRRzN/+cdPICsY0Yf0qwxdxseyCGODrgVtkBRFdPAJTyYxzRLpvTWoGu6
         RqsAtJ5D7+xP6YpK/nW1pF5jzRmTpPm2GXuKC1MGJC3cMKYlT5caz1OhbRDJ4GOPusjX
         ZN5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463728; x=1799068528; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ba0Ht/odYkqDP0AKX4ueKIt5RWMJ6Gq1kj29mL1rUXA=;
        b=KW9uh6PUq5xhXvp1QkRPdtEPyHUSkmsyJDgcRDmxhgKBAr1WNx/J26yJJ2MdwAeLIN
         +NNYGAJ+THdOlvnFd1KT/dS2mojlYphSQd39Eh1mGFKR7yZmquJRKTQyU3eT4VC17tLG
         k6wv4gsjxaKU3QnZg0AVrWLMyP/QTyrJ6VJKlWaQJEsISq+FTW6DSeLT1fxeu9kx8VYn
         n3XxjhElPni0vnnj/64As+lhFeBIgbNkRiHLsH3wVVfjKJHHlqB7F2vulLmrH5YdhqkY
         hM1RExTmH0olgfLERz1GqGsxOa6SnPIcBwvtc3zCa4oYDT9rOfdZ+9rfVA9CrWB/DtOK
         stgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463728; x=1799068528;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ba0Ht/odYkqDP0AKX4ueKIt5RWMJ6Gq1kj29mL1rUXA=;
        b=sgMzKg0Yu0E9MYqRaBP57gIMFmxk8Ewuu87JTySHocEV2UTD5vOB1NEHYsrfqVJmrY
         BR1VTSUQ9JV+XQj93eF2CVxrpm2OvDWbUO42dr5XZBLBxQgKsWROCFclGAOhEgyyMJDV
         GodmaejBYyD2an0lOY3qfr0fhNOS/yOAbsCyN6oboID2F5mSQtd1Xjoru7k3zy7FIzNK
         2Zv1Py0t9HORulRT5AyKJFEvqqmWtD9b9JlfzQZyM+qm8G0oxVhXN+nqMBi8Trc+6y03
         iMTc3DRmQgsDXVFpt8WR4UcrphrecFjfm3L1yAORR/4HVajESfBvfdR4QA6k/8KsmeA7
         Fv1Q==
X-Forwarded-Encrypted: i=1; AL+hErGjCxE4P1qCZjJE1gZ8HxmK14xsUjzFZS3+ffQvlQE7j9r0U7YI7GhqXBR716lCNXQ7CN3mHbTRtWG/UzNMLT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO0cajIF+T/ofQKYDJ+ctMwqH5AECwGJEtddSRcE1AylLMcUuR
	BhkFk8hzGDw55dfK4T6G4jVRHx47Oxqm1KeF65RSAcXTCilBFckHo+ltLfVGmq9be7VtfyTl9j7
	r/7uxjaIuatoPPtyT+5tgdDN116wvP4A=
X-Gm-Gg: AZFdTZc8hlSmBMazR0styiY5T3cZBnOJLaogKbxY15uG2IwsyY3iCV1qdPpFKhJX+PZ
	U4QojQoMapXEirgn/xTwsmTtSJPRoNQZ90LuYbbNsx8ziXEEH63VKr/FQmEfRkzlwTjZn0YfsXx
	PcDidUyAJDUjWMWbrPGaNE6j9+kezS11i0seUIGBfkNLkZR4uunlDn8k9mcsafFY+1EI6OcoWqh
	W4OiRb6EbAw6Oai+fawvirh17f2j6cabwNW3HPiG8u8GFmiSwAuGrebdImgHZPHbK2rej0hgNnf
	YNdcdJQ7VyjZ2jmelNxyW227NYJFk2jZpPQkVF7ST6VMMnjjEG/szlY/EhiLdfWBeaQWB3mlUZW
	WsuUEqc/4sB2LKQ6HOJxqgZqvKEP3hWS1BBz9ECkkKbx7cFNHzhP4yAKmi7Yyoz/zH1AMPOac/a
	BrOfQuD0i91fSJyuqz
X-Received: by 2002:a05:6808:c1a7:b0:580:a046:6379 with SMTP id
 5614622812f47-5899f1d917dmr16445674b6e.66.1798463728623; Mon, 28 Dec 2026
 05:15:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 13:15:26 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 13:15:15 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227102623.3485585-1-rolandschober1968@gmail.com>
In-Reply-To: <20261227102623.3485585-1-rolandschober1968@gmail.com>
From: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Date: Mon, 28 Dec 2026 13:15:26 +0000
X-Gm-Features: Aa3M54oRrdxgJbPhMMb-XI_56Jo5iHkQqmS162vCyrpk0doxiiyr2-wofDs99jg
Message-ID: <CAMuMMbri6PXwDz2XXQOK+TAb3kKksfH0ri96AWoTNpYiTTb3gQ@mail.gmail.com>
Subject: Re: [RFC PATCH v4 0/6] Bluetooth: PA: Periodic advertising sockets
To: Roland Schober <rolandschober1968@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Roland,

While working on PAwR responder support on top of your RFC v4, I ran into
a challenge with the existing ISO synchronization implementation.

Both ISO and PA sockets need to use the same HCI synchronization commands
and events. Since only one Create Sync procedure can be pending per
controller, we need to make sure they don't interfere with each other.

Zephyr handles this through a common periodic advertising synchronization
object used by both LE Audio and PAwR.

I think it would make sense for ISO and PA sockets to share the same
synchronization code in Linux. What do you think?

I'd also love to hear the Bluetooth maintainers' thoughts on this.

Best regards,
Kazem
