Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798787785;
	b=ZD8JPQPhWN94tU4tv67NN41T02FDnA+F7PBtYu4QSKfOZMcUC0zX1q7UWj9SXmlC9ut+
	 for9FWnMb22Hb26DkQE8KP7sp9x667N6LO3ppj70An9PaK9irPTGlfEBuOCEBkUiEiOVM
	 gpWUgLY/PSuJkKqAXrUV5LYOoemctxrxxRQTMJ/FrCgP7V5D/RdvqKY12t8H8c0SSphSY
	 +vd+6WYORY3xdOdae51jMGqcEXY2/EJ5bPnqBiEiiu/rNGVS60ahUH969v5z8y7/50B0E
	 66JI1jdR3QMVX0Glsute4zq2MkZZZyxFrr/WMOHW504SvWgxlL8MhOgBdtOuRsViizw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=u5SnuKLkitwvWqYzf1XRVJOgnX4HIcvXWXg2Qstbl/w=;
	b=Ut5TU0G1TG/67AANyt4LBpyhiX6YbVzmjn+YYHa5lKinwgvf1sxalQ+gdFOHtM2Nwld6
	 uefhsNAIhFrVIwdenTbh1PPOR7SbMq5KJcNrqaW0vu1qU+4+rD8GOmZYxBHClUP9OuNk5
	 NOT6kRFGM52dHfQnNPeCtBItAbx6yVw6Rf0FV8UObh4A2qmfsRhZ1sb+eLBeSoh6R6LU3
	 F7cSxDnbClTeDWxyCpyd95wQZExqh5P1tcjK5gpwxYc27HDlTB8k+dGfIHzQ72o28wiDU
	 LKLKaIFqNL4Au+2KzRprEQ3GwlRJAbn2EIbQ1DRu3n9rSsNALrxYV+ZtRCRapb6jFEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwFs9SMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E88A606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 07:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E88A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwFs9SMA
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68254272790so4266108d50.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 23:16:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798787784; cv=none;
        d=google.com; s=arc-20260327;
        b=FLM8kZWfXK/eTZj+4JiF2kSVLiCN9vU1uZ/1DeGEqkSjkE37t5+eYB+1eyrgvMy5CC
         D8nK1K2U9cMVE96rO8iejQMgsSvPgBNvDwg7Eg5fTave3IbM8owmk34aasIKmKvp4hG+
         xad4sbnrllXQImoyN07q5oBbVlu/oRb+6eRF+n1e03bsmxdLaRpHgEzfcf691gS8jN8m
         E6zWdTzdzIlu6ajGB+ohORpiNxfUE/L0u9tjftkAxtV7MY+XoPHMCuORb1gMYbyMla5N
         C91VwanLzc8XT8PSWakFHJjqHYkMC2z3sFfR2f2v0ypZ4Cn8iek2gG1nz4BbxEcTGYf3
         joaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=u5SnuKLkitwvWqYzf1XRVJOgnX4HIcvXWXg2Qstbl/w=;
        fh=w7htgp8l3eIJoSipJuUpELca7JGYXhq1d8YtUwfBf/k=;
        b=JO2oS+c/6O3OM4VzBmQXfNMPYrBtxZgKewQUJNPI/Iol5X0bZ14boRjlZ9wpTVaykR
         geI0AH5vawLdaw47u7ydR3ZvGpxQRb/Q3jhpOEmEptPKNQgSXjZhKN5q/DwcWXunb4T1
         n6m/OWpaD0Ky7Ax1KlMxNZwd25+2yt7z57TpChxyNU/wprkZc6AZlZOX9C6PhLjk8SPk
         Lv/+SmmlfPJZlRytcq2l30XXWuaTiVf44Vjk2n6F95Ef0rym2FmCR6GAHPw1Mc2Ai8cN
         TTVmMVBgJgEs8+m/GDHuCCwFa3RFUuHjXNRsvhTWOQItnYX2fDkB/a8H7fXbY1zu2KAw
         rF0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798787784; x=1799392584; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5SnuKLkitwvWqYzf1XRVJOgnX4HIcvXWXg2Qstbl/w=;
        b=pwFs9SMAq+2ehzR+3/HWFptTveexYbE+TDPfyFSpCAkfF10VoFItbpXa5XChJzTHN5
         d8yPE/0uG8nbEcTxuiKDpMQMmGkOfcmrPUC0sZ+uLm/kWY9Shy5M2mTgbvMPB/QCZbzu
         Eyt7BEgU9iJl8xKnmHe+v2HUmcjm6iCfXwUg6T4wh3UFEbmOLbffpQ2FYJEtj83cpuZm
         QiWvIZ+ycZ5Lc93i/zqMRuoQuWr9KUJeDZGDtEcSqlQO0YB9KjHnPV6tUQJxJo79iawx
         4lHVIOVjOHw8ecBa215VybrweF7sxaCM0RToDkT2g/bpBvqbtLTZvqDUgSNMSwOFMl09
         7MiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798787784; x=1799392584;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u5SnuKLkitwvWqYzf1XRVJOgnX4HIcvXWXg2Qstbl/w=;
        b=F4STCoSBFa8hxCwBgsj7mlA3LX7My/tugzZnPzl+yK2L983mg3EZIL+qT+SCIpIqym
         9itblkgqtanppBucMg23qDHNMi/FV0tItSD427Q9ZKeG/X5KcUSk2dmY1jdX0tsk9Ulv
         io/dOrxtXRL4XhkXjErS6utzriwcYYvgeA6sUNVXOY+UZPUYgQi0otXXW/tZajW+X29U
         vH7nkqxlo8Ggg/1Pml4MylZTqRAI+hlz4hqax5mP9e0KgMt5E7nEGsopndffNTfGD+sC
         zcnQzv7hh/TzxVYGYU5ymYkt2vXG3uZzV38yE8QtmgiAD+dHAPgRibVUyfii4w5jMy0A
         sO1g==
X-Gm-Message-State: AB4q+uHn22u1ogQ2CZb3uJkWubrxLPvChWP/BPsuOxFCBuiWnWomfoME
	20DaNK5ot/PqhWo8nxiTKg5VbUKWngAQ3+AEECTEQ65VZ67KoRxqyhYmXY0i39VZTNVSmbMobW5
	j7vjJHOd2DS4bUi8CWTYYsqxmsPy51DQBmoeVxDzuKB2Y
X-Gm-Gg: AZFdTZfmYmEAvb01kb1QIPSZx3j5cXlYSM1ZLl4kM2/uOeyKQTnAT3iQ/0ogvXPo/ZZ
	e+rSR8w2k17gs0//uqI6iIQdvKQgd1wQTL9GHRharefIPg4o2taOFDIu6HIXSnxT7nPOgWPiFQb
	f6FY93tIiphlC7B7nTIYoPYGaX2I+K/qwFZS5mmHdf63ghXmQTwqZf5Nsi0NCYlTe4QTYApW8T8
	GxqKVjpPNJ0uMVxF3+e43mUEb5Lcd4TyTvtOrAR6o6DPRCKMjxON3nSDAIIsjIIDu6QvAh23qIz
	41PG6sRHEPyO1Qr8CjtKFNshH+kCfHPXDoIE/EjJ/RGDDf6Qdz1YDrDImI7uES2D4QEGPIPGxvR
	cc7i+9E2ksQB6SS7r1nLm/0hsn3D4GAGFq9vt3fz8Sf1fRUzBL16F2yPfCe0ZL6enIBZ47V6h
X-Received: by 2002:a05:690e:1489:b0:681:fa5e:f902 with SMTP id
 956f58d0204a3-6820ebc7bbamr7606274d50.107.1798787784180; Thu, 31 Dec 2026
 23:16:24 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 23:16:23 -0800
In-Reply-To: <CANqZBDkn1SwBNOOCnTSz3AOgdC_g3ZfyYu+PdFXdn1BSHefbZQ@mail.gmail.com>
References: <CANqZBDkn1SwBNOOCnTSz3AOgdC_g3ZfyYu+PdFXdn1BSHefbZQ@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Cristian Velasquez <cvelas1000@gmail.com>
Date: Thu, 31 Dec 2026 23:16:23 -0800
X-Gm-Features: Aa3M54qyoX1IjPeLfTAoKXjVeiDYSt5clDFWP5YuhLqKeK9LiNZyqP5ZPw_1Z7o
Message-ID: <CANqZBD=04zHLBRV0nr5iXXvYzyYAHD2XzMgL1LqQbCs3gCJbVQ@mail.gmail.com>
Subject: Re: [BUG] Bluetooth: btusb: RTL8761CU (0b05:1d70) permanently leaks 1
 ACL TX credit on every dlen==252 (usb_len==256) packet, causing A2DP stall
 and link tx timeout
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, max.chou@realtek.com, 
	hildawu@realtek.com
Content-Type: text/plain; charset="UTF-8"

Follow-up with additional experimental results (no patch attached; the inline
diff in the initial bug report was only a test snippet):

1. Synthetic reproducer confirmed (6/6 = 100% failure in 6 seconds)
   Running `l2ping -s 244 -c 10 -t 1 <PEER_BDADDR>` against 0b05:1d70
   (generating HCI ACL TX packets with exact dlen == 252 / usb_len == 256)
   reproduced the credit leak deterministically: every dlen == 252 packet
   failed to return HCI_EV_NUM_COMP_PKTS, exhausting ACL credits and stalling
   TX within seconds.

2. USB ZLP and 1-byte USB Bulk OUT padding do NOT fix it
   Testing two targeted btusb experiments against `l2ping -s 244` with
   acl_mtu kept at 1021:
   - Setting URB_ZERO_PACKET on Bulk OUT when skb->len == 256: still leaked
     6/6 credits on dlen == 252 (255 TX, 249 NUM_COMP, 6 missing = all 6
     dlen == 252 packets).
   - Padding the Bulk OUT URB from 256 to 257 bytes (__skb_put_padto to 257
     while leaving hdr->dlen == 252): still leaked credits on every dlen == 252
     packet (and disrupted subsequent frames).
   This rules out a USB 256-byte ZLP / transfer-length boundary and indicates
   the RTL8761CU controller/firmware (0x719ceee3) specifically drops/mishandles
   HCI ACL packets with hdr->dlen == 252 (0x00fc).

3. Blanket acl_mtu = 251 clamp has a side effect; avoiding only dlen
== 252 works
   - With acl_mtu clamped to 251, Wmem stayed 0 and 100% of ACL packets
     returned HCI_EV_NUM_COMP_PKTS (no credit leak), but fragmenting every
     ~500B A2DP AAC frame into 3 HCI fragments caused the AirPods Pro 3 to go
     silent after ~2 minutes despite 100% L2CAP reassembly and completion.
   - Restoring stock btusb (acl_mtu = 1021, zero fragmentation) and avoiding
     ONLY exact dlen == 252 frames (via a userspace WirePlumber LD_PRELOAD shim
     that applies standard RFC 3550 RTP Padding P=1 + 1 trailing byte whenever
     an A2DP AAC RTP payload is 248 bytes, turning dlen 252 -> 253) has already
     intercepted 46 fatal packets over 22+ minutes of continuous playback with
     zero stalls and full native AAC audio quality.

This suggests the cleanest kernel-side workaround (if not fixed in RTL8761CU
firmware) would be to keep acl_mtu at 1021 and split ONLY ACL frames whose
length equals 252 (e.g., 250 + 2) in HCI/L2CAP fragmentation for affected
RTL8761CU controllers, rather than clamping acl_mtu globally to 251.
