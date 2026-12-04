Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357331;
	b=M/ONcChG7GoSQMH0bE3dHd0dU8VWSdOecrSildOB5eXNZ4baS+BxAzvBpK550Dy0uYE8
	 xl+BxP7Kdfjtj5KFzI+p+231oGYBtNC2Kk9sIR/lmX4usevhCx6f68DN78AUWvj7ZwI4z
	 hu4UtiFGWSDSqqCM10ezdklgn9TgBAIBoG8sZI+07K2+bbhUssmDDmHUiqR1eFL5NY5T4
	 QQb+bSC0m7eu7yinOwAyk0nz1dK/sgTLyiIdBZTCqlbLSmt5Q90LSB+ry6xcAcw++Ik0o
	 IG8dpKmA3ybFoCHmDUStBEzsvnnEqceE1o1wqCyzK1bSjtLRVmPGmjJ44jy8582IpkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J6CYTu8A26EMmU+iM+q9kYErX9rVUdvO/fRuzsLC+Yc=;
	b=sIyRLRlUIwpmLoxoSHdeVQwYNsI7DudVWzBe6C3KyWx0ryq58onJzWlSXHo0haXa7UOR
	 pqsBVTEK4qpvaLJxHOixDrDxhSyiTnOnUIjNgF1p5dVCOSNp1B0cfQRV8rT15dxf/GDLo
	 lhdkxqlbGsTLqtp2eM2cqqp3BclKz+tcqiVFe3Hbp//PD+4dOBwzaAUBUZDbzESdBmiUn
	 IL1HIEjxacwTVx0EzFJWzqRLj4I/kmyMXZeyZfrtonAfDZyLS1o9BKdpVPrtm6aawQyuz
	 S9l9PGP1Gg5CqKIx3LNpoj7ihjmvEvKZTqy5eK9/qq+fvbCv+dN6rX8Fd75QQrsxeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFlSlqx7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76EE606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 04:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C76EE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFlSlqx7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso529511eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 20:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796357330; x=1796962130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6CYTu8A26EMmU+iM+q9kYErX9rVUdvO/fRuzsLC+Yc=;
        b=XFlSlqx75gMYVkdU8YAWh7pD36Pc6x93s7qvQTTFJjObihFV1ltBGfaiQbL3az87Ou
         ic0KJ3Puk0cRYvmny/rPZnPI2bRG5pFigNRxRjkmC+5qqHx2SgBCfk/BWElXVkqhWZJy
         tpSN7VycODwptmk3NNWigmvbztiSHfz9xlqAJyhpzO/PB4etyq6LisD8yE5+CMAGn7wj
         PBZc+UiktBsGc8bZZzERqdJoXXpSJWjmDoXhyQueFltCo0Q/VJu9OaQ7XS6vhO4xc6Xw
         yxTo3u65NjJ6Bazbx5dEVn11En9ejTVfrCEdCbIyYs1kGffDZsq3LvaKamyT9ljseq5u
         UWNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357330; x=1796962130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J6CYTu8A26EMmU+iM+q9kYErX9rVUdvO/fRuzsLC+Yc=;
        b=rmrcqzmOg/ebDLu8A6BAHgPOaDjWxicu4RhHS+6exF8udOpYs3QePMpfh61aGJcOX8
         JOdNTeV6CboJm3oO8oDva1+fayii2UYWfqTtvNlGoz9ungAhss/c0dAfqngM65GA/SLW
         bWQihWGFIW1o+M4OpwIFvXAxx72Zs7L4njS/cDgEYag/iE0qlZJKTcTbDHhXLMzf41Td
         bKWhuTfAHSjixIYZjB1wWzM+KFKzy+WcRwZNbGJLdZQL9y/0mLuChOpWXi+5L2p7nenV
         aMLy1HJSh2V+VsUBAJ80ek1TG9g+51zvm0ird2GzocljUPmdFoSucE4+I6jiGudWA3U8
         emYA==
X-Forwarded-Encrypted: i=1; AL+hErE+VkP/vQGa/g40284w39wJPGpFXbDJak1OhWqJe/gdjhsbVzsYf4QoLkVvqaDNXPHR9a5eshPWjm1E03qkH0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R5UvBawjLKShXJBF06YGutYmgSZY1wFM4pM6pcMXsGo1bQMpj
	fr11QMgDHQ2mXRNza2HEuDQPfFlToeus5g091+4XCU+ffkfVUxCvedPB
X-Gm-Gg: AZFdTZeGRC8pd3WuKIBdx5Yuei0C+aEYqUIFJmkiJDUoj1XxIQXBzLnCcT/XNcpPpd1
	mGv4gfaVKyqTX68Sa+O7YII4j+KPRupGi3xhNyQIhrmrS+MiyMz3K4levppfvlJ65f3kqPMDd98
	5vyQ68+CofCFxAyMK02mPI5tlk8Z+oR90TFsMftYReDb3DrW/lFGnm/YJ/iRZkV3psl2/0ySDOe
	1MrGlJ4lYgKxKoGOx94MZpgxMq5/CAnYwPiCOeIaQsenPHeIbIj3NWtP0smdy/ttvFd4OKCJD7B
	Mki+cxnCF8aixSeMoQvSs9YTKaY6zi4JhK3utv5BXYyKVRqR96iwPODoOhoOmkZgn0dGlL38Duc
	EKn+x34VJuvMcroL2/XCxPKgTx+u33zOSKH9QRE3apSIUvLBs3aO288+SrsiyPZuEypHa4Cg1fi
	ubJeV7CiPwqYvj4rw7MNhhMr6e5Ua9sxEL6PcHjdOMS3zWibDST1pmQXwpgm6PMG0tRWtXnp9PT
	BkpolGPE64bdYnb1e9Zptx/IcmWVsBYOwytW/1Gbo1tIHLiEiZ6cpxOrYTU+CGbGB0fAKSUkXLS
	jLNtqtb3fHxGWcEHq/uTzFn35dQgw81eIp6SGn/XpsjcvX2K44HqqyfHI+G9GmVwJM4jVO4Sn/Y
	=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-387521cab7fmr765545eec.27.1796357329543;
        Thu, 03 Dec 2026 20:08:49 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm2690738eec.12.2026.12.03.20.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:08:48 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Kyle Pepper <cochcoder@proton.me>
Subject: Re: [PATCH] Bluetooth: hci_sync: Unfiltered scan for peers outside resolving list
Date: Fri,  4 Dec 2026 04:08:44 +0000
Message-ID: <20261204040846.786366-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128021848.3616395-1-weihong.guan@gmail.com>
References: <20261128021848.3616395-1-weihong.guan@gmail.com>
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

Gentle ping on this one. Following your point that the Address Resolution
flag shall be set whenever LL privacy is supported, I proposed a v2 in
place of the unfiltered scan: set HCI_CONN_FLAG_ADDRESS_RESOLUTION on the
params hci_explicit_conn_params_set() creates for an explicit connect, so
a connect by identity to a bonded private peer gets its IRK into the
resolving list.

It's ready and tested as described in my last mail. Should I send it as
v2, or would you rather have hci_conn_params_add() set the flag for every
new entry?

Thanks,
Weihong
