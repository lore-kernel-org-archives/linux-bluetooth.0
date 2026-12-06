Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517229;
	b=2dzsFAdjbM6JgkE4wEJaJPWL2h14tEtdwCMOSgetaDGuaIF+4qNwiTFHEgSMTdwHcF4+
	 8dWDyhgoa+olOCoEaufBDfGFZefltRWvx99YNLyh2bYuAj7oaShWS8ayGGz+9K85YtRX7
	 nCUKFqTXIIQELt4pQmWQVJFwqq60kwcuxrTPRPvc+U/0WRC6tqKaGjRxeDnmEydKDWMV/
	 C3cp9a/z19WQQo8kv9t+SX4e8QO1tFWmACe4Ldlf/YAfENYGdyeNE0H0IzURdFYxYSx3n
	 BaYEKvjgD293AFE4cccMNk7K03XDKqGbngbvSlF2NUwe0TcaoXTStSxraM8jo83+elA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLfQIxtw7cA9lPjImAIfXRSRNU4GJJ1ssM9eBzU04lU=;
	b=G2BER/5vBye0CBmGw0LapuEISLdS7y/VAtnd8UeeW17J+ta2hS2vN4N1sILQLw3rLeVv
	 81dolizXdpSuroPELwt9E5nD32dvwHMv2zY1EofmrnLMNyyjJTGN1LSAvJ7gPgscYmNKH
	 NQ4rhG4KZJgfRklOFT2ZXF+IASscsUYE/4ncxZVSEG3LQSNY3JkOuHGXx2sIviRDvlfu2
	 rs1b0icOoYtbprM6Z5PbPMGVLIiw5nMHneiJeZJrYbiJKF83ON7pkYVgfErq6KsbbZjDg
	 eLqKydb5WQuiaYs4uu9R9Bcpqy2wvWyTnWnYPCjmveITJ8WHIyVN1GLnTQJmhlcfG3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUEPOO9q;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4F3606A322
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 00:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUEPOO9q
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso27320965e9.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 16:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517228; x=1797122028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLfQIxtw7cA9lPjImAIfXRSRNU4GJJ1ssM9eBzU04lU=;
        b=DUEPOO9qC8n0+IpPjzdjLoxaxsiDdzqpHrnXYwLdvX+cv2wH7ywKpyWr089TTOJfrJ
         0Ee5br9c0HWz3esQnCvx/QSQZj0+M7kUyausp3BFzz8aF/lWn13lLvPvwv302kcSt213
         vXG7R4er3lySiwV3wHHp2gOSf+zHivy8RMb9twaZf2BU12CYPDE+pUHzvqk9ce4mmXF6
         Q5ao8aK+pD26I+AWDdYOxXNwkizHy95sGYaejagJKa1vI8GHzeQ7anGEv/ksM7Ds7HgY
         U0dkliqkQh8qCQ/j/myqOIVof9FNWLOuZKtqumkSvqhtk6dOsxjDzzoXFyvEZL+RKZBg
         JfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517228; x=1797122028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sLfQIxtw7cA9lPjImAIfXRSRNU4GJJ1ssM9eBzU04lU=;
        b=eQm7Q/JSuAT6FGdhXHrqGvh4w0uLRcowBVI2i6UfRy4PCA5+hgYevE6C1/jcbEBHZQ
         jcirV9Ry8tFlNWUMgBmzvztquvUZD4NqDOjoX+tCjvSHqtgqn89kmGmhra2FLmPUyZOu
         sFrSukQYsO8Q+frfR9fQ5/0L39DjBoCC2z+5gqqCtHHreQABIFx51to8ZekdQZgbjCtK
         /rmIqTjCFt5RsvJqSOJ/5hdyqya1hwdcl54WCAzPufJmvNpoClVdYZvt0mH3/l6aE+5t
         7gIZ5oqUB5lFL6S6Yik6gEBD30IloSLRIhVGblPDq0vOAGcJRpR7u/aozCmMzaRhiPxF
         c6JA==
X-Gm-Message-State: APuU4Z8HkUWGYo/9oGQHdvssMotF5cPa1tSOqKhUszvhMb0P6l1xs0td
	XQdLsYU6OPIXIoJimmbuJ2ARzIRBIz3jc/JDivkGBsDT0+L4Zh/IS5Fn
X-Gm-Gg: AZFdTZcjm8QfF0gINgqbdS01kL9v1YZmHY21lIoxW691DDT9K2O6sqTx83wedkPJhe7
	nQAScc/iZXOaQ9sAb3VyrQEEQRBHVzqdnpBiaJTJsIpexUrTSBxxrHiYgfMAI0jCF38ZNvK2B/L
	yZpluh80ZoLzfgj71jiR9AdzMKwieOoeGfODru3OyIMLSoVrHz+JKJdz/20HfL3Daw8ar6iLa40
	q+UQtRU0qSdSP1edLqIO4bHwkPRe5G9r9q5HJpya2baEciu7wdtjtygnSb6gbf6bVGs1Ixw3rVc
	kPp+ZKDqUx2VEXcFVQa3Xl+S+cta8jtUZVG64EWa3XCHZobx6Hdni7fL0b/nVtC0Eyv0u+UHagU
	BhNMMyZbkjZMTyQptcFch0ifctXVqKYc3hHn0AiWeBP1OHts1WTLsVQFNF/OPAYfex+b/5xz6az
	O5c978+thM9wB/5oekEGVrdrk0NrZOZvYUM9IJJ8QMK45i4u1pk2tavU6U7V2/fpHwUv5vbFQid
	nFWmpMA8A5W2Bf0NCX5/sSuLiEgPBGRfn8nOJ/qMu+nrJIFmW69yBcbQhhgymMNXTY1xxXNcr96
	jUFNKtuwVwtGb6UbyO0QV8l1
X-Received: by 2002:a05:600c:a105:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bbeb8a5089mr100417815e9.12.1796517227533;
        Sat, 05 Dec 2026 16:33:47 -0800 (PST)
Received: from kali ([169.224.126.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm140702995e9.0.2026.12.05.16.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:33:47 -0800 (PST)
From: Ali Firas <alishmery18@gmail.com>
To: luiz.dentz@gmail.com,
	marcel@holtmann.org
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: SCO: avoid deadlock in sco_conn_free()
Date: Sun,  6 Dec 2026 03:33:44 +0300
Message-ID: <20261206003344.85539-1-alishmery18@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260820174633.1570398-1-alishmery18@gmail.com>
References: <20260820174633.1570398-1-alishmery18@gmail.com>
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

Superseded by v2:
https://lore.kernel.org/linux-bluetooth/20261206003203.76893-1-alishmery18@gmail.com/
