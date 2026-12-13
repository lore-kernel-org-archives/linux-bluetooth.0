Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196150;
	b=uUFMiQZDc55DeRY44WZwR3P+b1zxapanp0fsVf+xoxcPnobSco0BHwwbO+o0UCT8L0hD
	 K/stnJP18KNGjeWUpsrCsrpCucnt44qx3NlrlhBXMHigWAR7RzXwUNRC8ngXYABacdWVK
	 QnGTPo+auKXmrn28UvMxdoV6BX0HwtKwk8FHGGeSvgBL2IBHqf6mvYpID6Jb7oyeycg6O
	 4amYJlgOBPtUlvkw8rk7+XHJVrZuSO/c86gMTUVrxIkuxJPPOkgJDU6ccWKjJMuzvQpTQ
	 6vai3YOI1slOMz2vuWmAxZurb9IHw8Gzg2QgpRZjIpKn720jl2h7pUzGUULoOoZXScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
	b=mYu5TZr8MqzaNJbLGENxBAEaLPxb0y7YRNFGAHLBnyNakXKe++Nj2fvwfv3co0BMcEXP
	 woFIinBrIDh4X6bJxKQEirt5r19L8VQih7is2p7i7jTC7dX2DbFCviuVsQDlRrcW4kPrB
	 gNd+nSKIQBWPBN/addSkcQDby8UzHvcJ/gGvXQ3kXPW2tg+jzO+JBpMf5hjpE8cBGjsUI
	 sAlIhcPYSL3d09HodBq3COgjmHiOmkrw7B/RS2afgRwm6nf+NoHAgC5HzKCPs173rxEOq
	 e0Prnqt3ibdIx3l9baqKC33Q6d5HQGcVrqU/jaQD+N/fdxUoOA0ucwXPX4kZs1LfyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/PBlUBg";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25509606A327
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 21:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25509606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/PBlUBg
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so439248966b.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 13:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196148; x=1797800948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
        b=f/PBlUBgHtWMowBKhnsp5TxFRYputuua9jZ8/dLcMZ+u4u1+CGEZPFIANFGvIxMJgW
         rIfW/ZPzr4sgpocH1xWyjds0mshMH4wxZTBvHKuZkl/p940bkKwxiLe77KAc6gBL9Mz/
         9Qakf0KlGBL673SC32GjA/TFSLPuPiQl0nC15OA/jxf8+8fCGzPXJ50KN17ZqTRkH1qb
         9NYpTZELuwk0aNA79AB87YKtG3p1QzekXcUVeblvCfkm3yA4cRP+30+wNSa708yX+apU
         xnvCSSc1pxfQvob6WM0KvlrhyeKinYRdNAm14VsI36E0VOWfGmnRuS2iWbFyA07I4BNb
         GwbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196148; x=1797800948;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
        b=UJ6wDq/iGxkDZUXbhcmZS1DolkUwranuOVC+NUdTwZ46Z9CPzYvhUFClIA893c0Nc8
         NYC7Meykw+0YaH/CzZznyODaJNfjjW7W09y8Fh8d1/GHdcpgkc5h2FlvMKnLa0TVcvEE
         Ds4HfAw6QV5FPi0GNFsuZdKk0udUi7F/1nM3uh3i/b1hsmR3ixXGHZXl2pJkXbG4l9uv
         fdU1kH6gxa3/IQ51CMT+DTlfsdoG+VnCGhTpxS291RclaquHPBZTqhOeLoyDwav7iHVv
         /DNsdvjHg2HSHJ803YqMEe8VcG8alGvpS8Umyg9pvNn+sUzdXN1zosVbWYF4BfIHozZL
         EV8g==
X-Forwarded-Encrypted: i=1; AL+hErElgf1ZDgN2yS/nVs67w5XGd2DckjXxJ1RW1sJo4Pe3BGgWZGMk6PwCxOqvvqPt7SMAiXHDSb4lBGqWBEnkYiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mxf/VtP6ahKzFV6CU4HZtgAqPa6ohlhQWiYgwaZ6fSUXoWwU5
	lVTstFoaifwp8Nyv1w8zsFEk65fmy5vkfRo+4Cm01M6ZQo2+s8G29NiH04ThOPfoDA==
X-Gm-Gg: AZFdTZfUVSuk9RDbzSPlA3xwcPsCjTynVllfEPNH8yyk1i6hXc9aGbahyfLANyOff4Y
	crb2DkO8DhGBAgvaENfGRN1UKbZKp6JzJ/hmbtGybrO5a8o6w+UImuzmKAgB4G+TaioX7p5/Jg3
	K7vLJh8CXQ1Dw9cCox9dcXYirwjia7JTmrHAqe4fHq8iGbk64XarGwNoyC3XzbF972+GM/jhydw
	vU0A//t1DnelBYMCuFo+1NA4GEsO/+C8k5tEb+/XTdxN2X8gCT0ykVP4UCLEdYMKk/xqVkdS85V
	m9f8YpV9gQ+Gb558r8LZ9u3cQkkqWXsQBEXNHtK79a5j1NngodWdVdiM7tHqI8vAP8Eg41yic/H
	UexWyJ5DoLqNWA1AInfgXhn9kn4NMLIOAk+90+fASBfSoQ/L3qLHleClQwbef3Jcaf/Z07Ut634
	Vdq00DdAVeqd/YUWjqIJ517p9R0/xn8FlTGVXssig+XIPdrottxeK1Xfrac8D5n2/iUhahpkh3H
	XA3AHpWHKyfVpgzJuHiQ94BBrcQCJY3jAq7jLL4x4NTOK8zf/bgdOgx5W6JslljlXmoyZoFNDyy
	nf8B7LBnTfFOHGLcV1mur36MpPwnPrYamUwB8egSQ8g7pavd0hNx+60OwRT+REonjCQ+24yNka2
	sK+o73wvCBLu1rywG9mjJSvW6uinA2eKUF8x4CRTDC+RIoIUG8ZL7+lrR5AZO7WBwufAeoLkM96
	dMQ7s=
X-Received: by 2002:a17:907:d8f:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c55eddc15eemr331815366b.32.1797196148341;
        Sun, 13 Dec 2026 13:09:08 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788ea1sm97762366b.25.2026.12.13.13.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:09:07 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
Date: Sun, 13 Dec 2026 22:09:05 +0100
Message-ID: <20261213210905.71686-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212220803.571116-1-mo@mowerk.net>
References: <20261212220803.571116-1-mo@mowerk.net>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Timo,

On Sat, 12 Dec 2026 23:08:03 +0100, Timo Könnecke wrote:
> On a WCN3950 (F(x)tec Pro1-X, SM6115) the firmware download after the
> baudrate change fails now and then:
>
>   Bluetooth: hci0: QCA TLV response size mismatch
>   Bluetooth: hci0: QCA Failed to request file: qca/cmbtfw12.tlv (-84)

Reproduced and tested on a Xiaomi Mi A3 (SM6125, WCN3950 product 0x0f /
ROM 0x0102 / SoC 0x40070120, 3.2 Mbaud, qca/cmbtfw12.tlv + cmnv12.bin)
on a 7.3.3-based kernel by power-cycling Bluetooth via btmgmt (2 s apart):

- Unpatched (33 setups): 20 first-try, 7 needed 1-3 retries, 5 failed all
  4 attempts with TLV size mismatch (one left HCI_Reset timing out with
  -110 until hci_uart reload).
- Patched (100 setups): 0 size mismatches, 94 first-try, 6 succeeded on
  1 retry, 0 failures.

The 6 retries each logged "Frame reassembly failed (-84)" 11-15 ms after
the version read (when the baudrate event normally arrives, ~11 ms median),
followed by the 100 ms baudrate-change timeout -- so the event arrived
corrupted and the retry recovered cleanly.

Tested-by: Majid Hajiheidari <majidhhdri@gmail.com> # sm6125-xiaomi-laurel-sprout

Thanks,
Majid
