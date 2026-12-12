Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087004;
	b=IZ1/Ly0V+rGowGa30uM+rbv9lzugUFgQPaYsFChfROLKBmJ5ACAOp61R+mSd1HbdMR0f
	 2VxVT9kpoWqSZSYB7O/x1Juc/mzHTzNkpgMLCBRC8Dj6vzVLhcOHLVCdwAIm1PqKo5PMY
	 o/UN4cCsBQoZHThgAa2X/1eJ5Ll9l2EAkcgsGW2dhGrJ1P/LZA2LTSKgg74nfki8J/JUr
	 2YaLdyUgOVn/W3WC2rVZ/rUhOQW0lOPSvcT/whNIWrbUlu5fjBz3jCU+RqrK5dZEL+LGW
	 xAIjE0/dbnLPvBM9K7s0PGXktRMDYhv1WOF7uMfZpn17tVJiFZmiVxwYNmKPz/Zq+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ebCEOhtKVnH5LmZ082EJ4ZljWSf58LZG50SW3pOieQo=;
	b=JgyQYw3bMLs/lhB8/szFOUNOEjKXxrjBQpCu/48r4P4NfrxNVEcXUbvDFNU6Ogf0Sdor
	 4VZGj+CwyesWwZApdKqIY9hq9Ov6mhaNerHjD458iSzwtVfHIK/TIMLu/b4843S9DOlf3
	 C4+/M2qmNlhwF5htT04MSilgv6cayNUbJY+BfCUieQ0kSnprcBN8C0Wr5WjnleOwQkn2A
	 XHCtBET2mW/K50WN4kSfet0FecHyEz302sGdgcSLUsQbne6DVkiWj8CpoDXajHGkEAY7h
	 u47m8Pw2lKIwjO1QPfpUz/a3v1lDizelbocoOS191mRA1xblWwulnwzdiDghFPCkUng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9Xk9cr0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00053606A31D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 14:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00053606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9Xk9cr0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so10155215e9.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 06:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087002; x=1797691802; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ebCEOhtKVnH5LmZ082EJ4ZljWSf58LZG50SW3pOieQo=;
        b=P9Xk9cr01G8ObMXuZkJuIRkjl8/5ohxtY/3H+L4sF7kRlAV9eOfzCDyICjGcs6r00j
         onSSA4TtxqtuYno/KUm30RnNxNwY+JtRlk0AcYi90cCD7KR8Ge6Dw2MUsUi+4w8cTIIo
         2eKCGilSNKpTe/Z7IfA949D2u6gNnfQbCHuH3qnqQesv2vTX3AlalHFXko7nn0OZHGsl
         Zx0NPjRfKooFA0W3Xy+Gn/2r4va18y/irTreFiMCQN+2otTHco1D2WaYR/chV5JbFHFU
         5ekbni8mRENNElLzzZmjdgfGphszl9xUS/FCA4OgLnD3KvJCgqaSXClcRScy65jRn2xI
         8Yew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087002; x=1797691802;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ebCEOhtKVnH5LmZ082EJ4ZljWSf58LZG50SW3pOieQo=;
        b=dehTGC2XbAE+WOxg1dRLhqNiUoJ7faIUrUxR9m2wSvpWnGO3EpUK/1AewfRLkEyZ9s
         MEmHMS6/7VBlYxJFMwG4ei2OrH54qOlwVqonY9yRwoa1K5YrNAmDjUaw4oqZDWOubTVO
         HwrYC+cH+Vr6xsmmtzhjY+0+BNUIK7ZZW8PBdBY9tzO/wXoGm++HxjLfGKiO6u+WO0Xl
         eXWRElBbMIcum6nCiIk3PA5q77Ndp6EUF/buf/stefxeQLsloc3XsDdhh8gVopnE7VmW
         5Qj8ctXncAFGmxmoFNKUA1NbeEBd7sF61U4NILor6CZtKNpDKfqwhyRK4hzQ/A1M3QZG
         GGpA==
X-Forwarded-Encrypted: i=1; AL+hErELN429Qkb9nYwhKhuEtHCX6w7EgTbOcL/+sUXUwz0jNm/3ysEqOO0dL13sZH0tkEjxiWjt6JnkcpKccb1YzYM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vicpZkD0+FM8ibhGmKf1t+YvnOJ4x2gI6mWIkebFlDiCOqc8u
	GyeL9vpeFd7e/QcYlOQaLqeDNUXBTr40ZLmiLSur0F4tLeyENOTx9QJ7
X-Gm-Gg: AZFdTZfxcFPBFgdwJZGvbkOkFsmT2nOCJqnLgMziBnd3U16upnpKnSA2D4lW3EoslIA
	zrHl2hlm9isVAsy6DTgdVnIozo1STiotJPepaiohu/DXWr39MBjs/kvFmQkgLwGYNZ/NpYyu32b
	OU4NdHgOxRODHmuzvWJA6c6ZiOww6fF3CTkkD6pmLjrMY4YR8KGgNmgRoi/fF7VE2vT2Bi+KfW4
	i4DJXUD92oNg7k6yI5i2qFAhx5oN3Nuu/CZt8kE2eDOqaUU9rC07rsUqMJJvAWQ7kAQz7bpibX2
	vST7DMmXPW6MzZHkYwRyGnVu02svMLW/533ZPGFsot/WkpRwXQonwvjEh0LH34RYh6ODqSElsZ7
	AjDpwhIcws3P+cAoR0br1PsgXZlOHSOA9FvgWht2RlxoVN3ia1ow65UeCXH7GMoZPTrSxNyCLXF
	hgado5j99FgEu0YQeZRRbza2XPQwdhMVKdm4rkYIVwSkD92nPTntIDeblqgFmTSxahG/im37BH4
	88IpVbkIUsCyvmjroyx+hjXnRsqGYwhejBHqr3LRx8+llT5ZO2ZP0ZwSB7Py9c1LGlxDC3sKuE7
	giqQ9GfSVD+rRLgad07jznXPbm9pGVP4gXz6LmeICpxTM5g9PGJshoFtIrz5ZNbi7x6mB2eGb7t
	Vd4PQTz5glGlXio40eQeHE1suKp2sejw0pO4MMXp3OyuF
X-Received: by 2002:a05:600c:8b04:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bc31c2b332mr56720175e9.12.1797087002089;
        Sat, 12 Dec 2026 06:50:02 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm165739195e9.3.2026.12.12.06.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:50:01 -0800 (PST)
Message-ID: <c8445e62b121825ce8b051378453b14d4ecf90af.camel@gmail.com>
Subject: Re: [RFC PATCH BlueZ v2 0/2] Prepare ASHA connection parameters
 before audio
From: Andrea Mastellone <artu72@gmail.com>
To: Kyle Pepper <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Sat, 12 Dec 2026 15:50:00 +0100
In-Reply-To: <cover.1797037665.git.cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me>
	 <cover.1797037665.git.cochcoder@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-12 at 03:51 +0000, Kyle Pepper wrote:


Hi Kyle,

I tested v2 on my pair: Nucleus 7 (left, no LE 2M) and Nucleus 8
(right), Intel AX210, Linux 7.3.8 with the ident 0 fix and a 3.75 ms
CE length, PipeWire 1.6.12 with the ASHA code of master.

The baseline is BlueZ 5.88 with the ASHA commits from master up to
your base (d3e258ce4 to 7eddaac98, plus ede096782, which 7eddaac98
needs, and 4292e8c5b). Your two patches applied on top with one
conflict, in asha_source_device_remove() against 4292e8c5b; I kept
both calls. One difference from your setup: 7.3.8 sends
MGMT_EV_CONN_SUBRATE only on a subrate change, so the interval STATUS
is never sent here, with or without the series.

Each run had four cycles: bluetoothctl power off/on, so that both
devices attach again, then a wait of 5, 5, 5 and 75 s, then 30 s of
speech, with btmon throughout. One run on the baseline, one with the
series.

Patch 1: the 20 ms/latency 10/1 s request goes out 0.7 to 1 s after
the connection, together with the PHY request. In cycle 1 the links
moved to 20 ms, but both devices asked for 30 ms/latency 5/6 s again
1.3 to 1.7 s later, so at stream start the Acquire update was a real
change again. In cycles 2-4 no update went on air, because the links
had been created at 20 ms already (see below). So with these devices
the attach request has no lasting effect, as in Luiz's second point.
It does no harm either.

Patch 2: on the N7, LE Set PHY with only 2M for TX and RX gets an LE
PHY Update Complete with status 0 and 1M/1M within 4 ms of the
command. No error, and the link is fine, so the 2M-only preference
is safe on a 1M-only device. The AX210 already moves the N8 to 2M by
itself about 0.8 s after connecting, so the patch changes nothing
there. With the series there is no PHY request on the CoC at START.

Starts: the baseline had 4/4 clean starts, with no expired packets in
the first second. With the series 3/4 were clean, and in cycle 3 only
the left side played. That was not your patches but the kernel issue
I reported here:

https://lore.kernel.org/linux-bluetooth/6530efe818eb4ebbd3b50ef77615373e738=
62a3c.camel@gmail.com/

The Command Complete for the N7's Write Authenticated Payload Timeout
(sent from hci_encrypt_change_evt) ended the pending wait for the
N8's LE Extended Create Connection. The kernel sent LE Create
Connection Cancel, the controller completed the connection anyway and
answered Command Disallowed, and the kernel dropped the handle. The
link stayed up in the controller, BlueZ never saw the N8 connected,
and PipeWire played to the N7 only. No raw HCI commands were sent
from userspace this time. Since one side can stay silent in your runs
too, it may be worth looking in your captures for a Create Connection
Cancel answered with Command Disallowed.

One more thing, seen in both runs. The Load Connection Parameters
that BlueZ sends at Acquire (20 ms, latency 10, 1 s supervision
timeout) stays in the kernel and is used to create the next
connection. In cycles 2-4 of both runs, all six first connections
after power on dropped about 1.1 s later with Connection Timeout
during encryption (Encryption Change status 0x08), and were created
again at once. In cycle 1 the links were created at 30 ms/latency
5/6 s, and none dropped. I have only seen this after power off/on so
far, and I have not looked at why the devices go quiet right after
connecting, but a 1 s timeout leaves no room for it. The two devices
then reconnect together, which is where the race above hit. Patch 1
loads the same parameters at attach, so they would apply to the next
connection even without a stream. Would it make sense to load the
device's own parameters again after STOP or at disconnect, so that
new connections are not created with the 1 s timeout?

I can share the captures if they help.

Thanks,

Andrea
