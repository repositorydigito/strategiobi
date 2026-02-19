{{-- Vista para mostrar el dashboard de Power BI en un modal --}}
<div class="w-full h-full overflow-hidden">
    <iframe
        src="{{ route('admin.power-bi.preview', $record) }}"
        class="w-full h-full border-0"
        allow="fullscreen"
        style="border: none; width: 100%; height: 100%;"
    ></iframe>
</div>
