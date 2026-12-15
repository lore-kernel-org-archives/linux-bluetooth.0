Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336447;
	b=S/s0wSqYfDnyNO5U6U7yjIcSuYOqa1maFXnOCEzcr8p/pJcWAmS1Yva15j0c9P3FMBTG
	 NDEbU3mVFfChEVS/qWIMM0nPyTa37afzH6LKaNSBeou/W/KLCaeSHDSPrvuSU9jpjWYDX
	 bADyMVUn1KvUGK8kwszZoeP8m61f/WGt3JSCvD1u114muhqM3XKRjd95Rcko+UMo7lSGc
	 H/0UeIYBLMJvlG0XmvrxYMocYnAxlsNHlaheRfjH6CFrwv7Pe4/w7RvGuD6YrM+plugAF
	 ZayoBjZakqx5IWSzBaZToh4pGrc77YDiVoQiLfX/v1BCIBJunj8A4Cossw3DQYlvwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
	b=c6DdNbatICV2aIADhFtGrwdPYFwxL/YfbSLldhyC2n0tSrLktCBdD3O8J3oX6OHWgYkd
	 B1jB7MT2kDi/aqMDrDEtGFFw88RjqCryWvU+tBrXPiss7g6zIPVauKy4BADJGkTFEMkae
	 mOQrMnEIPCMVgYhbfrVJEaePkjgagvD3OaMdSbT84/oIE5cNSEmxLjD0PFzr3PPXkP4ux
	 mjs+936aC1nc37vb9a9xi2IsfhKvZMBpCwCJtPNXP3LfNOxYfr5s158oOx4n/I/1pd7II
	 keoSLKHqjeXX3dN025UUwEWEFCR6ipN7Kw1MYcBHU9KcZZv2Qh+3d5awBj3I3Wn71Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAFF606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FAFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0621eec70so6288765ad.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 04:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797336446; x=1797941246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=juxai4V1NXRiDvUAxt4vZE4mEtgtvZZszhpzOIXtpwixCtKnSY6pKmYjQBGyJ9F83O
         YOUreuApzmmfUed7FRNfb+OifijNOPbSY0/WQJjae7Otu2xmcCQt0xEh2D/5lA1XBlIb
         JSwRHs1AyGJaLCVcxgMTnzvp99Wqh41WGIkJIEdbLUSBfLPVVXBJr6n3PtR7rOEsc7zS
         r4eKwi1sZ3KgHrTw4/cwov5CAmilMXYYS4Cv6Edu8+wfK3PvpXLJcKVoETbDqFdU1jhh
         zS5z7aXMdbVViIYq6dttDhYqBDTDb1UoEeCzahztkmih/OPSQb402cNo6YJfKuoBaEk7
         YFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336446; x=1797941246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=1SW5HDADNYUKlNzAVhCzQmCLXrjAGVo4CoRy43tcpENcHyxt77ju3sSJyUGmlyAPAv
         BYnSFoBZrJ73YwStXhMaGYm0unszlnLCYByiRq6IEVnKe6i5oRYzxrz5EsHnQH6UbGKi
         kyKS+vD9/dd76ePmOJUX1A9GRXztu2uNaRRFWBz//nJQLk7jADyLFj4RUnCJZegTmRGs
         DMPatLfVPI3pND1V3xktV/9USTaYSqvlyZgMGnq8Vz+HgV4MLgbjBp2Zpu14vidOg0EH
         mTxz+oGMSr2Bt8wwKbwPz3jIiPQnY3vRO1ix7QJ2sQXen93n6gvfunU1SIuQyFjYaDZG
         WBBQ==
X-Forwarded-Encrypted: i=1; AL+hErHs8srDmbJx3dl+chTIlZGLRY96Fss5EtJfKNkh5cu/SBSrWBLF+1AWW5ryAaIsxjjDGOk3Tv29/mRw8+K1284=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0ateua45T4Nd2RBe9ELxscywp4D09cKFmV0D2qMzWidmjN/As
	v72y1H3GgoGE3UFX+38B3s7oWSRdJKgZ6jdTNfRxZKQzKMQslOspVb9XgppgDN+h5K4=
X-Gm-Gg: AZFdTZeTkfkKu51lb/RSD6cMIStsB2BBhF7fxUtOzPEttGYWhrZUZOLNy99D9Vw4R2n
	xyMtA07VXaHa24sKUMB6BKn5j0yBqG7p1NNvVYjhWpuecT1d9t7rgAmVxnsZUNMGA1vjnojIKyx
	AfYwGdeKKAaC7+U/gx8sKXv9bXFfZ1vXxUm2jdnh7110lluCBf5kDKsqDfvanj4c9DYXQ7mWYvS
	H5NwkF2LOJ2VHBgBsABVZ4SBygcqBEiMrVbDH2H5tRFfPLCTyFx9AB8TIHRNIbbqSD9L3KNDq8m
	zCZyTORcE+gnXE09EsLpL2FXw0CU/RJDZZxBzvM+bFbP0sZcmbh/DQgu09EuQ9fgfi5QJkRQkSb
	IYxrQWFolOdcTatvI8lgPfQtQk1oE8qOMoGBsWHE1JqQFhACzSSpXM1V9439BXjuZO/Ai6cpyGX
	3VdDDLgCgbVeE75QnOf5V8q1sZvkXj7J81srUcL4rHyzHJau5yBB5/aQ0hWEpV/2nJg9Ne77AQX
	1XcOUNfBYb8gb2sFFzOUDVlQQ8z14Ks4fEcpztFj4dlVlTCvY5YL4Zn0Abpe8gRL6/h69HjYhYQ
	H4QO1I7ik7SRUOAjDtdYGbesDJfsfZ4oqKtnMbYxwFpD/KYKf4OnuA2HLH15kz8y9a8RhWJotEr
	ekVpscCoBy3m2/BtUNEDTmkgVX4OZp9HCHHvCuIxRuMvJ6Lhc
X-Received: by 2002:a17:903:3245:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f504803b67mr19050295ad.34.1797336445941;
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2d55asm17205835ad.25.2026.12.15.04.07.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Message-ID: <e9363a74-b2f0-435f-bf07-0edd9d0f0b0a@kernel.dk>
Date: Tue, 15 Dec 2026 05:07:23 -0700
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:39 AM, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> I've applied these now, thanks!  Let's see if testing has any problems,
> and if you want to address the sashiko comments, feel free to send
> follow-on patches.

Thanks! I'll go over the emails and see if anything warrants a followup
fix, and if so, send that out.

-- 
Jens Axboe
